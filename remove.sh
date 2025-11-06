#!/bin/sh

selected="$(find * -maxdepth 0 \
	-not -name '.*' \
	-not -name '_*' \
	-not -name '*.sh' \
	| fzf)"

if [ -z $selected ]; then
	echo "No repository selected."
	exit 1
fi

echo "/var/git/update-index.sh" | xargs sed -i "s| /var/git/$selected/||g"

rm -rf /var/www/git/$selected/
rm -rf /var/git/$selected/
