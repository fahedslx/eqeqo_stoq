#!/bin/bash

# Consolidate content into a single SQL file
all="all.sql"

# Ensure the all file is empty
> "$all"

# List of directories
directories=("general" "storage" "manufacturing" "people" "money")

# List of file types
types=("db.sql" "structure.sql" "procedures.sql")

# Loop through each directory and file type
for dir in "${directories[@]}"; do
	for type in "${types[@]}"; do
		file="./sql/$dir/$type"
		# Check if the file exists before including it
		if [[ -f "$file" ]]; then
			echo "-- Content of $file" >> "$all"
			cat "$file" >> "$all"
		fi
	done
done

# Optionally include the content file if it exists
# content_file="./extra/content.sql"
# if [[ -f "$content_file" ]]; then
# 	echo "-- Content of $content_file (optional)" >> "$all"
# 	cat "$content_file" >> "$all"
# fi

# Optionally include the test file if it exists
# test_file="./extra/test.sql"
# if [[ -f "$test_file" ]]; then
# 	echo "-- Content of $test_file (optional)" >> "$all"
# 	cat "$test_file" >> "$all"
# fi


echo "Content has been consolidated into $all"
