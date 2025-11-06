#!/bin/sh

if [ -z $1 ]; then
	echo "No arguments given."
	exit 1
fi

git init --bare $1

cp ~/_templates/post-receive /var/git/$1/hooks/
echo "/var/git/$1/hooks/post-receive" | xargs sed -i "s|name=\"\"|name=\"$1\"|g"
echo "/var/git/update-index.sh" | xargs sed -i "s|> index.html|/var/git/$1/ > index.html|g"

rm /var/git/$1/description
echo "No description" > /var/git/$1/description
echo "git://niliara.net/$1" > /var/git/$1/url

mkdir /var/www/git/$1
ln -s /var/www/git/logo.png /var/www/git/$1/
