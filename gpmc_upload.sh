#!/bin/bash

shopt -s globstar
IFS=$'\n' # Input Field Separator
touch .googlephotosarchive list newones

function run_upload_1 () {
  df -h | grep workspace
	count=`find . -maxdepth 1 -type f \( -iname \*.mp4 -o -iname \*.mkv -o -iname \*.webm \)| wc -l`
	if [ $count -ge 1 ]
		then
			gpmc ./ --delete-from-host --saver 
	fi
}

function run_upload_5 () {
  df -h | grep workspace
	count=`find . -maxdepth 1 -type f \( -iname \*.mp4 -o -iname \*.mkv -o -iname \*.webm \)| wc -l`
	if [ $count -ge 5 ]
		then
			gpmc ./ --delete-from-host --saver 
	fi
}

function rename_all () {
for f in *.mp4; do
  base="${f%.mp4}"
  new=$(echo "$base" \
    | sed 's/1080p.WEB-DL.x264-CiTiDeL//g' \
    | sed 's/\./ /g' \
    | sed 's/  */ /g' \
    | sed 's/[[:space:]]*$//')
  mv "$f" "$new.mp4"
done
}

function download_gdrive () {
  grep -vxFf .googlephotosarchive ~/list > newones
  for i in `cat newones`
  do
    if grep $i .googlephotosarchive > /dev/null
       then
       echo "File exists in Google Photos"
       else
	   gdrive download --no-progress --skip $i
       echo $i >> .googlephotosarchive
       #rename_all
	   run_upload_5
    fi
  done
}
run_upload_1
download_gdrive
run_upload_1
exit 0
