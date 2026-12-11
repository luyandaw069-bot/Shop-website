#!/bin/bash

greet() {
echo "WELCOME!!, $1 today it's $date"
}
echo ""

greet "$1"

WEBSITE=$(ping -c 1 google.com)
if [ "$?" = "0" ]; then
echo "WEBSITE EXISTS!!"
else
echo "WEBSITE DOESN'T EXIST!!"
fi
echo ""

for FILES in bash.sh website.html notes.txt staff-list.txt
do
echo "$FILES"
done
echo ""

COUNT="1"
while [ "$COUNT" -le "3" ]
do
echo "Backup in progress"
COUNT=$((COUNT+1))
done
echo ""

mkdir ~/project-backup
echo "Backup Done!!"
