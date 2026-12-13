<?php
/**
 * Projects page catalog generator (exponential.earth /about/projects, node 909), 2026-12-03.
 *
 * Reads the Official Status List export (design/exp2027/data/statuses.json, the machine-readable part of the OSL) and
 * renders the server-side catalog of the page as two template partials:
 *
 *   design/exp2027/templates/parts/projects/stats.tpl    the counts of the header
 *   design/exp2027/templates/parts/projects/catalog.tpl  the Supported / Approved / Community Projects tabs and cards
 *
 * and a small report, design/exp2027/data/catalog-report.json (what was shown, what was left out and why).
 *
 * Shown: status supported, approved or community; not installed by default in Exponential 6; type
 * exponential-extension on Packagist (a package that is not on Packagist yet is shown as "first release pending").
 * A package on Packagist shows its newest release (the highest stable version of its Packagist p2 metadata, else the
 * highest pre-release) as a "Release <tag>" link to that tag on GitHub. 2026-12-08: the page had been generated once,
 * on 2026-12-03, from a Packagist list taken before most first releases, and showed 272 released packages as pending;
 * run this again after every release batch and every change of the Official Status List.
 * Never shown: deprecated, default-installed (counted for the "Built into Exponential 6" note), any other type.
 *
 * Usage (as the site user, from the installation root):
 *   php extension/exp_ecosystem/bin/php/generate_about_projects_catalog.php [--source=<statuses.json>] [--packagist=<list.json>]
 *     --source     default design/exp2027/data/statuses.json of this extension; a new export is copied over it first
 *     --packagist  a saved https://packagist.org/packages/list.json?vendor=<v>&fields[]=type answer; by default the
 *                  list is fetched once per vendor. A failed fetch stops the run (FAIL) and changes nothing.
 * Prints PASS with the counts, or FAIL and exits 1. Writes the partials only when every step worked.
 */

if ( PHP_SAPI !== 'cli' ) { exit( 1 ); }

$ext = dirname( __DIR__, 2 );
$design = $ext . '/design/exp2027';
$opts = getopt( '', array( 'source:', 'packagist:' ) );
$dataSource = $design . '/data/statuses.json';
$source = isset( $opts['source'] ) ? $opts['source'] : $dataSource;

function fail( $msg ) { fwrite( STDERR, "FAIL: $msg\n" ); exit( 1 ); }

$raw = @file_get_contents( $source );
$data = $raw === false ? null : json_decode( $raw, true );
if ( !is_array( $data ) || !isset( $data['items'] ) || !is_array( $data['items'] ) ) { fail( "no items in $source" ); }

const SHOWN = array( 'supported', 'approved', 'community' );
const SHARE_URL = 'https://share.exponential.earth';
const PROJECTS_URL = 'https://projects.exponential.earth';
const STORE_URL = 'https://appstore.exponential.earth';
const REVIEW_URL = 'https://github.com/se7enxweb/exponential-community/issues/new';
const SUPPORTED_DOC_URL = 'https://github.com/se7enxweb/exponential/blob/main/doc/eng-us/SUPPORTED_EXTENSIONS.md';
const SUPPORTED_DOC_FALLBACK = 'https://github.com/se7enxweb/exponential/tree/main/doc/eng-us';
const GROUP_VISIBLE = 6;

/* ---------- Packagist: one list per vendor ---------- */
$vendors = array();
foreach ( $data['items'] as $i ) { $vendors[strtok( (string)$i['package'], '/' )] = true; }
$packagist = array();
if ( isset( $opts['packagist'] ) )
{
    $list = json_decode( (string)@file_get_contents( $opts['packagist'] ), true );
    if ( !isset( $list['packages'] ) ) { fail( 'no packages in ' . $opts['packagist'] ); }
    $packagist = $list['packages'];
}
else
{
    $ctx = stream_context_create( array( 'http' => array( 'timeout' => 30, 'user_agent' => 'exponential.earth projects page' ) ) );
    foreach ( array_keys( $vendors ) as $v )
    {
        $answer = @file_get_contents( 'https://packagist.org/packages/list.json?vendor=' . rawurlencode( $v ) . '&fields[]=type', false, $ctx );
        $list = $answer === false ? null : json_decode( $answer, true );
        if ( !isset( $list['packages'] ) ) { fail( "Packagist list of vendor $v not fetched" ); }
        $packagist += $list['packages'];
    }
}

function urlOk( $url )
{
    $ctx = stream_context_create( array( 'http' => array( 'method' => 'HEAD', 'timeout' => 15, 'ignore_errors' => true, 'user_agent' => 'exponential.earth projects page' ) ) );
    $h = @get_headers( $url, false, $ctx );
    $code = '';
    foreach ( is_array( $h ) ? $h : array() as $line )
    {
        if ( preg_match( '#^HTTP/\S+\s+(\d+)#', $line, $m ) ) { $code = $m[1]; } // the last status line, after redirects
    }
    return $code === '200';
}

/*
 * The newest release of a package on Packagist, from its p2 metadata: array( tag, date ) or null when it has only
 * branches. A failed fetch returns false (the run stops: all or nothing).
 */
function newestRelease( $pkg )
{
    static $ctx = null;
    if ( $ctx === null ) { $ctx = stream_context_create( array( 'http' => array( 'timeout' => 30, 'user_agent' => 'exponential.earth projects page' ) ) ); }
    $answer = @file_get_contents( 'https://repo.packagist.org/p2/' . $pkg . '.json', false, $ctx );
    $meta = $answer === false ? null : json_decode( $answer, true );
    if ( !isset( $meta['packages'][$pkg] ) || !is_array( $meta['packages'][$pkg] ) ) { return false; }
    $best = array( 'stable' => null, 'pre' => null );
    foreach ( $meta['packages'][$pkg] as $v )
    {
        $norm = (string)( $v['version_normalized'] ?? '' );
        if ( $norm === '' || stripos( $norm, 'dev' ) !== false ) { continue; }
        $kind = preg_match( '/-(alpha|beta|rc|patch|a|b)/i', $norm ) ? 'pre' : 'stable';
        if ( $best[$kind] === null || version_compare( $norm, $best[$kind]['n'], '>' ) )
        {
            $best[$kind] = array( 'n' => $norm, 'tag' => (string)$v['version'], 'date' => substr( (string)( $v['time'] ?? '' ), 0, 10 ) );
        }
    }
    $b = $best['stable'] ?: $best['pre'];
    return $b ? array( 'tag' => $b['tag'], 'date' => $b['date'] ) : null;
}

/* ---------- text helpers ---------- */
function h( $s )
{
    // HTML-escaped, and the template engine's braces as entities so no text is ever read as template code
    return str_replace( array( '{', '}' ), array( '&#123;', '&#125;' ), htmlspecialchars( (string)$s, ENT_QUOTES | ENT_HTML5, 'UTF-8' ) );
}
function oneLine( $s, $max = 150 )
{
    $s = trim( preg_replace( '/\s+/u', ' ', strip_tags( (string)$s ) ) );
    // the product is called Exponential: rename the old product name, never a kernel symbol (eZContentObject ...)
    $s = preg_replace( '/\b(?:eZ|ez|EZ)\s?[Pp]ublish(?:\s+(?:4|legacy|Legacy))?\b/u', 'Exponential', $s );
    if ( mb_strlen( $s ) > $max )
    {
        $cut = mb_substr( $s, 0, $max );
        $sp = mb_strrpos( $cut, ' ' );
        $s = rtrim( $sp > $max * 0.6 ? mb_substr( $cut, 0, $sp ) : $cut, " ,.;:-" ) . '…';
    }
    return $s;
}
function slug( $s ) { return trim( preg_replace( '/[^a-z0-9]+/', '-', strtolower( $s ) ), '-' ); }

/*
 * The description of a card. data/description-overrides.json ({"vendor/name": "text"}) wins; a decision note of the
 * list ("decided 2026-...") or an empty review note ("no description, unclear purpose") counts as no description.
 */
function describe( $pkg, $raw, $overrides )
{
    if ( isset( $overrides[$pkg] ) && trim( $overrides[$pkg] ) !== '' ) { return oneLine( $overrides[$pkg] ); }
    $s = oneLine( $raw );
    if ( preg_match( '/^decided \d{4}-|no description|unclear purpose/i', $s ) ) { return ''; }
    return $s;
}
/* A short review note of the list (it starts in lower case: "site-specific", "overlaps recaptcha ...") */
function isNote( $s ) { return preg_match( '/^\p{Ll}/u', $s ) === 1; }

$overrideFile = $design . '/data/description-overrides.json';
$overrides = is_file( $overrideFile ) ? json_decode( (string)file_get_contents( $overrideFile ), true ) : array();
if ( !is_array( $overrides ) ) { fail( "$overrideFile is not a JSON object" ); }

/* ---------- select ---------- */
$shown = array( 'supported' => array(), 'approved' => array(), 'community' => array() );
$left = array( 'deprecated' => 0, 'default_installed' => 0, 'other_type' => array(), 'other_status' => array() );
$builtIn = 0;
$pending = 0;
$released = 0;
foreach ( $data['items'] as $i )
{
    $status = strtolower( (string)$i['status'] );
    if ( $status === 'deprecated' ) { $left['deprecated']++; continue; }
    if ( !in_array( $status, SHOWN, true ) ) { $left['other_status'][$status] = ( $left['other_status'][$status] ?? 0 ) + 1; continue; }
    if ( !empty( $i['default_installed'] ) ) { $left['default_installed']++; $builtIn++; continue; }
    $pkg = (string)$i['package'];
    $onPackagist = isset( $packagist[$pkg] );
    if ( $onPackagist && ( $packagist[$pkg]['type'] ?? '' ) !== 'exponential-extension' )
    {
        $left['other_type'][] = $pkg . ' (' . ( $packagist[$pkg]['type'] ?? '?' ) . ')';
        continue;
    }
    if ( !$onPackagist ) { $pending++; }
    $repo = rtrim( (string)$i['repository'], '/' );
    $release = $onPackagist ? newestRelease( $pkg ) : null;
    if ( $release === false ) { fail( "Packagist metadata of $pkg not fetched" ); }
    if ( $release ) { $released++; }
    $title = basename( $repo ) ?: substr( strrchr( $pkg, '/' ), 1 );
    $cat = isset( $i['category'][0] ) && $i['category'][0] !== '' ? $i['category'][0] : 'Other';
    $sub = isset( $i['category'][1] ) ? $i['category'][1] : '';
    list( $vendor, $short ) = array_pad( explode( '/', $pkg, 2 ), 2, '' );
    $shown[$status][] = array(
        'package' => $pkg,
        'title' => $title,
        'repo' => $repo,
        'desc' => describe( $pkg, $i['description'] ?? '', $overrides ),
        'install' => trim( (string)( $i['install'] ?? '' ) ) ?: 'composer require ' . $pkg,
        'packagist' => $onPackagist ? 'https://packagist.org/packages/' . $pkg : '',
        'release' => $release ? $release['tag'] : '',
        'release_url' => $release ? $repo . '/releases/tag/' . rawurlencode( $release['tag'] ) : '',
        'release_date' => $release ? $release['date'] : '',
        'store' => !empty( $i['in_store'] ) ? STORE_URL . '/appstore/view/app-detail/(vendor)/' . $vendor . '/(package)/' . $short : '',
        'category' => $cat,
        'subcategory' => $sub,
    );
}
foreach ( $shown as $k => $list )
{
    usort( $list, function ( $a, $b ) { return strcasecmp( $a['title'], $b['title'] ); } );
    $shown[$k] = $list;
}
$counts = array_map( 'count', $shown );
if ( array_sum( $counts ) === 0 ) { fail( 'nothing to show' ); }

$supportedDoc = urlOk( SUPPORTED_DOC_URL ) ? SUPPORTED_DOC_URL : SUPPORTED_DOC_FALLBACK;

/* ---------- render ---------- */
$labels = array( 'supported' => 'Supported', 'approved' => 'Approved', 'community' => 'Community Project' );

function card( $p, $status, $label )
{
    $id = 'pr-c-' . slug( $p['package'] );
    $search = strtolower( $p['title'] . ' ' . $p['package'] . ' ' . $p['desc'] . ' ' . $p['category'] . ' ' . $p['subcategory'] );
    $o = '<li class="pr-card pr-card-' . $status . '" data-pr-search="' . h( $search ) . '">';
    $o .= '<div class="pr-card-head"><h4 class="pr-name">' . h( $p['title'] ) . '</h4>';
    $o .= '<span class="pr-badge pr-badge-' . $status . '">' . h( $label ) . '</span></div>';
    $o .= $p['desc'] === '' ? '<p class="pr-desc"><em>No description yet.</em></p>' : ( isNote( $p['desc'] ) ? '<p class="pr-desc pr-desc-note"><b>Review note:</b> ' . h( $p['desc'] ) . '</p>' : '<p class="pr-desc">' . h( $p['desc'] ) . '</p>' );
    if ( $p['subcategory'] !== '' ) { $o .= '<p class="pr-cat">' . h( $p['subcategory'] ) . '</p>'; }
    $o .= '<div class="pr-cmd"><code id="' . $id . '">' . h( $p['install'] ) . '</code>';
    $o .= '<button type="button" class="sc-copy pr-copy" data-copy="#' . $id . '" aria-label="Copy the install command of ' . h( $p['title'] ) . '">Copy</button></div>';
    if ( $p['packagist'] === '' ) { $o .= '<p class="pr-pending">First release pending</p>'; }
    $o .= '<ul class="pr-links">';
    if ( $p['release'] !== '' )
    {
        $o .= '<li><a href="' . h( $p['release_url'] ) . '"' . ( $p['release_date'] !== '' ? ' title="Released ' . h( $p['release_date'] ) . '"' : '' ) . '>Release ' . h( $p['release'] ) . '</a></li>';
    }
    $o .= '<li><a href="' . h( $p['repo'] ) . '">GitHub</a></li>';
    if ( $p['packagist'] !== '' ) { $o .= '<li><a href="' . h( $p['packagist'] ) . '">Packagist</a></li>'; }
    if ( $p['store'] !== '' ) { $o .= '<li><a href="' . h( $p['store'] ) . '">App Store</a></li>'; }
    $o .= '</ul>';
    if ( $status === 'community' )
    {
        $review = REVIEW_URL . '?title=' . rawurlencode( 'Review request: ' . $p['package'] );
        $o .= '<p class="pr-help"><b>Help modernize it:</b> <a href="' . h( $p['repo'] . '/issues' ) . '">Issues</a>'
            . ' <a href="' . SHARE_URL . '">Share</a> <a href="' . PROJECTS_URL . '">Projects</a>'
            . ' <a href="' . h( $review ) . '">Request a review</a></p>';
    }
    return $o . '</li>';
}

function cards( $list, $status, $label )
{
    $o = '';
    foreach ( $list as $p ) { $o .= card( $p, $status, $label ) . "\n"; }
    return $o;
}

$intro = array(
    'supported' => 'Maintained by 7x, CJW and the Exponential project: current, released and working with Exponential 6. These are the Supported packages you add yourself; the rest of the Supported set is already built into every installation.',
    'approved' => 'Reviewed and usable with Exponential 6: active, typed as an Exponential extension, PHP 8.5 lint clean and not duplicating a built-in feature. Grouped by category; open a group to see all of it.',
    'community' => 'Published and installable, but not reviewed yet. Each one moves up to Approved once someone modernizes it and it passes a review. Pick one, fix what you find and ask for a review.',
);

$out = "{* GENERATED by extension/exp_ecosystem/bin/php/generate_about_projects_catalog.php from design/exp2027/data/statuses.json\n"
     . "   (" . h( $data['generated'] ?? '' ) . "). Do not edit by hand: change the Official Status List and run the generator. *}\n";
$out .= '<div class="pr-catalog" id="pr-catalog">' . "\n";
$out .= '<div class="pr-search" id="pr-search" hidden><label for="pr-q" class="pr-search-label">Search all ' . array_sum( $counts ) . ' extensions</label>'
      . '<input type="search" id="pr-q" class="pr-search-input" placeholder="Name, purpose or category: tags, captcha, search, newsletter" autocomplete="off">'
      . '<p class="pr-search-status" id="pr-status" aria-live="polite"></p></div>' . "\n";
$first = true;
foreach ( $labels as $k => $label )
{
    $out .= '<input type="radio" name="pr-tab" id="pr-tab-' . $k . '" class="pr-radio"' . ( $first ? ' checked' : '' ) . '>' . "\n";
    $first = false;
}
$out .= '<div class="pr-tabs" role="presentation">';
$tabNames = array( 'supported' => 'Supported', 'approved' => 'Approved', 'community' => 'Community Projects' );
foreach ( $tabNames as $k => $name )
{
    $out .= '<label for="pr-tab-' . $k . '" class="pr-tab pr-tab-' . $k . '">' . $name . ' <span class="pr-count" data-pr-count="' . $k . '">' . $counts[$k] . '</span></label>';
}
$out .= "</div>\n<div class=\"pr-panels\">\n";
foreach ( $tabNames as $k => $name )
{
    $out .= '<section class="pr-panel pr-panel-' . $k . '" id="' . $k . '" aria-labelledby="pr-h-' . $k . '">' . "\n";
    $out .= '<h3 class="pr-panel-title" id="pr-h-' . $k . '">' . $name . ' <span class="pr-count">' . $counts[$k] . '</span></h3>';
    $out .= '<p class="pr-panel-info">' . h( $intro[$k] ) . '</p>' . "\n";
    if ( $k === 'supported' )
    {
        $out .= '<ul class="pr-grid">' . "\n" . cards( $shown[$k], $k, $labels[$k] ) . "</ul>\n";
        $out .= '<p class="pr-builtin"><b>Built into Exponential 6:</b> ' . $builtIn . ' more Supported packages ship with every installation, so they are not listed here. '
              . '<a href="' . h( $supportedDoc ) . '">Supported Extensions</a> lists them.</p>' . "\n";
    }
    else
    {
        $groups = array();
        foreach ( $shown[$k] as $p ) { $groups[$p['category']][] = $p; }
        uksort( $groups, function ( $a, $b ) use ( $groups ) { return count( $groups[$b] ) - count( $groups[$a] ) ?: strcasecmp( $a, $b ); } );
        $out .= '<nav class="pr-cats" aria-label="' . $name . ' by category">';
        foreach ( $groups as $cat => $list ) { $out .= '<a href="#' . $k . '-' . slug( $cat ) . '">' . h( $cat ) . ' <span>' . count( $list ) . '</span></a>'; }
        $out .= "</nav>\n";
        foreach ( $groups as $cat => $list )
        {
            $gid = $k . '-' . slug( $cat );
            $out .= '<section class="pr-group" id="' . $gid . '" aria-labelledby="' . $gid . '-t">';
            $out .= '<h4 class="pr-group-title" id="' . $gid . '-t">' . h( $cat ) . ' <span class="pr-count">' . count( $list ) . '</span></h4>' . "\n";
            $out .= '<ul class="pr-grid">' . "\n" . cards( array_slice( $list, 0, GROUP_VISIBLE ), $k, $labels[$k] ) . "</ul>\n";
            if ( count( $list ) > GROUP_VISIBLE )
            {
                $more = count( $list ) - GROUP_VISIBLE;
                $out .= '<details class="pr-more"><summary>Show ' . $more . ' more in ' . h( $cat ) . '</summary>'
                      . '<ul class="pr-grid">' . "\n" . cards( array_slice( $list, GROUP_VISIBLE ), $k, $labels[$k] ) . "</ul></details>\n";
            }
            $out .= "</section>\n";
        }
    }
    $out .= '<p class="pr-none" hidden>No ' . strtolower( $name ) . ' match your search.</p>' . "\n";
    $out .= "</section>\n";
}
$out .= "</div>\n</div>\n";

$stats = "{* GENERATED by extension/exp_ecosystem/bin/php/generate_about_projects_catalog.php; do not edit by hand. *}\n"
       . '<ul class="dl-stats pr-stats">'
       . '<li><b>' . $counts['supported'] . '</b> Supported to add</li>'
       . '<li><b>' . $counts['approved'] . '</b> Approved</li>'
       . '<li><b>' . $counts['community'] . '</b> Community Projects</li>'
       . '<li><b>' . $builtIn . '</b> built into Exponential 6</li>'
       . "</ul>\n";

$report = array(
    'generated' => date( 'c' ),
    'source' => $source,
    'source_generated' => $data['generated'] ?? '',
    'shown' => $counts,
    'built_in' => $builtIn,
    'first_release_pending' => $pending,
    'with_release' => $released,
    'left_out' => $left,
    'supported_doc' => $supportedDoc,
);

/* ---------- write, all or nothing ---------- */
$targets = array(
    $design . '/templates/parts/projects/catalog.tpl' => $out,
    $design . '/templates/parts/projects/stats.tpl' => $stats,
    $design . '/data/catalog-report.json' => json_encode( $report, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE ) . "\n",
);
if ( realpath( $source ) !== realpath( $dataSource ) ) { $targets[$dataSource] = $raw; }
foreach ( $targets as $file => $content )
{
    if ( !is_dir( dirname( $file ) ) && !mkdir( dirname( $file ), 0755, true ) ) { fail( 'cannot create ' . dirname( $file ) ); }
    if ( file_put_contents( $file . '.new', $content ) === false ) { fail( "cannot write $file.new" ); }
}
foreach ( array_keys( $targets ) as $file ) { rename( $file . '.new', $file ); }

printf( "PASS: supported %d, approved %d, community %d shown; built in %d; with a release %d; first release pending %d; left out: deprecated %d, default-installed %d, other type %d\n",
    $counts['supported'], $counts['approved'], $counts['community'], $builtIn, $released, $pending,
    $left['deprecated'], $left['default_installed'], count( $left['other_type'] ) );
