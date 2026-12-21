<?php
/**
 * File containing the ezecosystem refresh download statistics cronjob part
 *
 * Renews, in the background, the cached GitHub, Packagist and SourceForge answers the Download Statistics page
 * (full/download_statistics.tpl, /download/statistics) is built from, before they expire. The githubstats operators
 * only fetch again when a cached answer is older than their CacheTTL (10 hours), so without this the first visitor
 * after an expiry waited for about 300 outside requests. Here every answer older than RefreshAfter (6 hours) is
 * fetched again with the operators themselves, so visitors always find a valid copy. Younger answers are left alone,
 * so the frequent runs of the default cronjob part cost nothing between renewals. A failed fetch keeps the old copy.
 *
 * The repositories mirror full/download_statistics.tpl; keep the two lists in step.
 *
 * @copyright Copyright (C) 1999 - 2026 7x. All rights reserved.
 * @license http://www.gnu.org/licenses/gpl-2.0.txt GNU General Public License v2 (or any later version)
 * @package ezecosystem
 */

// Answers older than this are fetched again (seconds); must stay below the operators' CacheTTL of 36000
$refreshAfter = 21600;
// The releases of a repository without a Packagist package give the page its newest release (packaged repositories
// take theirs from the exppackagestats release catalog), so they are renewed on every run of the timer (15 minutes):
// a new release shows within about 15 minutes. 6 requests a run, well inside the token's hourly limit.
$releasesRefreshAfter = 840;

// repository => array( Packagist package or '', SourceForge project or '' )
$repos = array(
    'exponential' => array( 'se7enxweb/exponential', 'exponentialcms' ),
    'exponential-starter' => array( '', 'exponential-starter' ),
    'exponential-platform-legacy' => array( 'se7enxweb/exponential-platform-legacy', 'exponentialplatformlegacy' ),
    'exponential-platform-nexus' => array( 'se7enxweb/exponential-platform-nexus', 'exponential-platform-nexus' ),
    'cjw-exponential-platform-nexus' => array( '', '' ),
    'exponential-platform-dxp-skeleton' => array( 'se7enxweb/exponential-platform-dxp-skeleton', '' ),
    'exponential-platform-v4x-dxp-skeleton' => array( 'se7enxweb/exponential-platform-v4x-dxp-skeleton', '' ),
    'exponential-platform' => array( 'se7enxweb/exponential-platform', 'exponentialplatform' ),
    'exponential-platform-legacy-starter' => array( '', 'exponential-platform-starter' ),
    'exponential-platform-nexus-starter' => array( '', 'exponential-nexus-starter' ),
    'exponential-platform-dxp-starter' => array( '', 'exponential-dxp-starter' ),
    'cjw-exponential-platform-nexus-starter' => array( '', '' ),
    'exponentialbasic' => array( 'se7enxweb/exponentialbasic', 'exponentialbasic' ),
);

// Make the operators treat answers older than $refreshAfter as expired, for this run only
foreach ( array( array( 'githubstats.ini', 'GitHubSettings' ), array( 'packagiststat.ini', 'PackagistSettings' ),
                 array( 'sourceforgestats.ini', 'SourceForgeSettings' ) ) as $setting )
{
    eZINI::instance( $setting[0] )->setVariable( $setting[1], 'CacheTTL', $refreshAfter );
}

$callOperator = function( $operator, $name, array $named )
{
    $value = null;
    $tpl = null;
    $operator->modify( $tpl, $name, array(), '', '', $value, $named );
    return $value;
};

$github = new GitHubStatsOperator();
$packagist = new PackagistStatOperator();
$sourceforge = new SourceForgeStatsOperator();
$calls = 0;
$errors = 0;
$count = function( $value ) use ( &$calls, &$errors )
{
    $calls++;
    if ( !is_array( $value ) || isset( $value['error'] ) )
        $errors++;
};

foreach ( $repos as $repo => $info )
{
    foreach ( array( 'clones', 'views', 'releases' ) as $type )
        $count( $callOperator( $github, 'github_stats', array( 'repo' => "se7enxweb/$repo", 'type' => $type ) ) );
    if ( $info[0] !== '' )
        $count( $callOperator( $packagist, 'packagist_stats', array( 'package_name' => $info[0] ) ) );
    if ( $info[1] !== '' )
        $count( $callOperator( $sourceforge, 'sourceforge_stats', array( 'project' => $info[1], 'start_date' => '', 'end_date' => '' ) ) );
}
// The releases of the repositories without a Packagist package, once more with the short refresh age
eZINI::instance( 'githubstats.ini' )->setVariable( 'GitHubSettings', 'CacheTTL', $releasesRefreshAfter );
foreach ( $repos as $repo => $info )
{
    if ( $info[0] === '' )
        $count( $callOperator( $github, 'github_stats', array( 'repo' => "se7enxweb/$repo", 'type' => 'releases' ) ) );
}

// The list of every se7enxweb package (Packagist and npm) is no longer built from these operators: the extension
// exppackagestats fetches it every 6 hours (its own timer) and the page reads the stored figures (2026-12-12).

// The Exponential Installer's public statistics (install.exponential.earth, operator installer_stats): renewed when
// the copies are older than half of their CacheTTL, so the page never waits for the installer's API either
require_once 'extension/githubstats/classes/installerstatsoperator.php';
$installerIni = eZINI::instance( 'installerstats.ini' );
$installerIni->setVariable( 'InstallerStatsSettings', 'CacheTTL', (int)( $installerIni->variable( 'InstallerStatsSettings', 'CacheTTL' ) / 2 ) );
$installer = new InstallerStatsOperator();
$installerStats = $installer->stats( 30 );
$calls++;
if ( $installerStats['error'] !== '' )
    $errors++;

if ( !$isQuiet )
    $cli->output( "Download statistics: $calls answers checked (renewed when older than " . ( $refreshAfter / 3600 ) . " h, releases without a package " . ( $releasesRefreshAfter / 60 ) . " min), $errors failed" );

?>
