#!/bin/bash

welcome() {
echo "Welcome, $1 today it's $(date)"
}

welcome Luyanda

echo ""

find ~ -name "index.html"
if [ "$?" = "0" ]; then
echo "The website exists!!"
else
echo "The website does not exist!!"
fi

echo ""

for FILE in staff.txt staff2.txt notes.txt index.html
do
echo "$FILE"
done

echo ""

COUNT="1"
while [ "$COUNT" -le "3" ]
do

echo "Backup in progress"
mkdir ~/BACKUP
cp ~/Shop-practical/staff.txt ~/BACKUP/staff.txt
echo ""
COUNT=$((COUNT+1))
if [ "$COUNT" -eq "3" ]; then
break
fi
rm -rf ~/BACKUP
done
echo "Backup done"
