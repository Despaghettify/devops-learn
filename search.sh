#!/bin/bash
totalFiles=$(ls src | wc -l)
echo "Total files: $totalFiles"

for file in src/*
do
	if [[ $file == *.html ]]; then
		echo -e "\e[34mHTML file found: $file\e[0m"
	elif [[ $file == *.js ]]; then
		echo -e "\e[36mJS file found: $file\e[0m"
	elif [[ $file == *.txt ]]; then
		echo -e "\e[35mText file found: $file\e[0m"
	else
		echo "File found: $file"
	fi

	echo "File: $file" >> fileLog.txt
done

echo "New colors added"
