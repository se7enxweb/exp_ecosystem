<?php /* #?ini charset="utf-8"?
# eZ publish configuration file for content

# BC: Enable ezxml literal tag usage
[literal]
AvailableClasses[]
# The class 'html' is disabled by default because it gives editors the
# possibility to insert html and javascript code in XML blocks.
# Don't enable the 'html' class unless you really trust all users who has
# privileges to edit objects containing XML blocks.
AvailableClasses[]=html
CustomAttributes[]

[CustomTagSettings]
AvailableCustomTags[]=separator
AvailableCustomTags[]=children_menu
AvailableCustomTags[]=video
# 2026-12-12: one card per public demo on /about/demo (design exp2027, ezxmltags/demo_card.tpl)
AvailableCustomTags[]=demo_card
# 2026-12-20: the newest release of a package line inside any text (ezxmltags/exp_latest.tpl, exppackagestats catalog)
AvailableCustomTags[]=exp_latest
IsInline[exp_latest]=true
# 2026-12-20: the maintained lines of packages as a table, from the same catalog (ezxmltags/exp_release_matrix.tpl)
AvailableCustomTags[]=exp_release_matrix

[folder]
SummaryInFullView=enabled

[article]
SummaryInFullView=enabled
ImageInFullView=enabled

[children_menu]
CustomAttributes[]=align
CustomAttributes[]=limit
CustomAttributes[]=like
CustomAttributesDefaults[align]=right
CustomAttributesDefaults[limit]=5
CustomAttributesDefaults[like]=left_menu
#menu modes: 'left_menu' | 'top_menu' | 'children' or ''

[video]
CustomAttributes[]=width
CustomAttributes[]=height
CustomAttributes[]=source
CustomAttributes[]=allow_full_screen
CustomAttributes[]=allow_script_access

# One public demo as a card (the /about/demo page): screenshot, name, address, what it shows (the tag's own text,
# with a "What to try" list), the sign-in box with copy buttons, and the reset schedule. image = node id of an image
# object. Up to two sign-ins (admin_url/user/password, admin2_url/user2/password2, labels signin_label/signin2_label).
# Without a password the box shows signin_note instead. Template: design/exp2027/templates/content/datatype/view/ezxmltags/demo_card.tpl
[demo_card]
CustomAttributes[]=anchor
CustomAttributes[]=title
CustomAttributes[]=badge
CustomAttributes[]=url
CustomAttributes[]=url_label
CustomAttributes[]=image
CustomAttributes[]=resets
CustomAttributes[]=signin_label
CustomAttributes[]=admin_url
CustomAttributes[]=user
CustomAttributes[]=password
CustomAttributes[]=signin2_label
CustomAttributes[]=admin2_url
CustomAttributes[]=user2
CustomAttributes[]=password2
CustomAttributes[]=signin_note

[ChildrenNodeList]
ExcludedClasses[]=folder
ExcludedClasses[]=link

# The newest release of a package line inside text, from the release catalog of exppackagestats (updated every 15
# minutes), so versions in pages never go stale. package = Packagist name; line = 1.3, 2.5, 0.0 ... (empty: newest
# line); show = version, date, php, synergy, command, link. The tag's own text is shown when the package is unknown.
# Template: design/exp2027/templates/content/datatype/view/ezxmltags/exp_latest.tpl
[exp_latest]
CustomAttributes[]=package
CustomAttributes[]=line
CustomAttributes[]=show

# The maintained release lines of packages as a table, from the release catalog of exppackagestats: line, latest
# release, date, PHP, 7x Synergy, DXP it is built on, Exponential 6 kernel (Legacy Bridge). packages = comma separated
# Packagist names; caption optional; the tag's own text is shown under the table.
# Template: design/exp2027/templates/content/datatype/view/ezxmltags/exp_release_matrix.tpl
[exp_release_matrix]
CustomAttributes[]=packages
CustomAttributes[]=caption

*/ ?>
