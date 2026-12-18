<?php
/**
 * ezjscore server functions of exp_ecosystem (ezjscore.ini [ezjscServer_expecosystem]).
 *
 * downloadCount: the kernel's own download counter of a file attribute, for the "downloads" badge of the Tech Deck
 * (home page section #tech-deck and the deck's own page).
 *
 *     GET /ezjscore/call/expecosystem::downloadCount::<object id>::<attribute id>   (Accept: application/json)
 *
 * The figure is ezbinaryfile.download_count, which content/download raises by one for every download that reaches
 * the kernel (eZBinaryFileType::handleDownload). The kernel keeps one counter per version of the object; the sum of
 * every version of the attribute is returned, because a new version (for a changed description) starts its own
 * counter at 0. "since" is the object's first publication: the counting starts with it.
 *
 * Only for an object the current user may read, and only for an ezbinaryfile attribute of that object; anything
 * else answers ok=false, so the page hides the badge instead of showing a wrong number.
 *
 * @license GNU General Public License v2.0 (or any later version)
 */
class expEcosystemServerFunctions extends ezjscServerFunctions
{
    /**
     * @param array $args object id, content object attribute id
     * @return array ok, count, since (ISO 8601), since_label
     */
    public static function downloadCount( $args )
    {
        $fail = array( 'ok' => false );
        $objectId = isset( $args[0] ) && ctype_digit( (string)$args[0] ) ? (int)$args[0] : 0;
        $attributeId = isset( $args[1] ) && ctype_digit( (string)$args[1] ) ? (int)$args[1] : 0;
        if ( $objectId <= 0 || $attributeId <= 0 )
        {
            return $fail;
        }

        $object = eZContentObject::fetch( $objectId );
        if ( !$object instanceof eZContentObject || !$object->attribute( 'published' ) || !$object->canRead() )
        {
            return $fail;
        }

        $db = eZDB::instance();
        $rows = $db->arrayQuery(
            "SELECT SUM(b.download_count) AS downloads, COUNT(*) AS versions
               FROM ezbinaryfile b, ezcontentobject_attribute a
              WHERE a.id = b.contentobject_attribute_id
                AND a.version = b.version
                AND a.id = $attributeId
                AND a.contentobject_id = $objectId
                AND a.data_type_string = 'ezbinaryfile'" );
        if ( !is_array( $rows ) || !isset( $rows[0] ) || (int)$rows[0]['versions'] === 0 )
        {
            return $fail;
        }

        $since = (int)$object->attribute( 'published' );
        return array(
            'ok' => true,
            'count' => (int)$rows[0]['downloads'],
            'since' => gmdate( 'c', $since ),
            'since_label' => gmdate( 'j F Y', $since ),
        );
    }
}
