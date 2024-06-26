#!/bin/bash

# Consolidate content into a single SQL file
all="all.sql"

# Ensure the all file is empty
> "$all"

# List of directories
directories=("general" "storage" "manufacturing" "people" "money")

# List of file types
types=("db.sql" "structure.sql" "procedures.sql" "content.sql")

# Loop through each directory and file type
for dir in "${directories[@]}"; do
	for type in "${types[@]}"; do
		file="./$dir/$type"
		# Check if the file exists before including it
		if [[ -f "$file" ]]; then
			echo "-- Content of $file" >> "$all"
			cat "$file" >> "$all"
		fi
	done
done

# Optionally include the test file if it exists
test_file="./test.sql"
if [[ -f "$test_file" ]]; then
	echo "-- Content of $test_file (optional)" >> "$all"
	cat "$test_file" >> "$all"
fi

echo "Content has been consolidated into $all"
