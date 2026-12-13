#!/bin/bash

# Test for optional siteacecss shell argument
if [[ -z "$1" ]]; then
siteaccess="ezwebin_site_user";
else
siteaccess="$1";
fi

# Refresh static cache of the root node
./extension/exp_ecosystem/bin/shell/generatestaticcacheindexes.sh $siteaccess / ' ';

# Refresh static cache of the /GitHub node
./extension/exp_ecosystem/bin/shell/generatestaticcacheindexes.sh $siteaccess /GitHub ' ';

# Refresh static cache of the /Issues node
./extension/exp_ecosystem/bin/shell/generatestaticcacheindexes.sh $siteaccess /Issues ' ';

# Refresh static cache of the /Mirror node and it's children
./extension/exp_ecosystem/bin/shell/generatestaticcacheindexes.sh $siteaccess /Mirror;

# Refresh static cache of the /Mirror/Share.ez.no-Forums node and it's children
./extension/exp_ecosystem/bin/shell/generatestaticcacheindexes.sh $siteaccess /Mirror/Share.ez.no-Forums;


exit;
