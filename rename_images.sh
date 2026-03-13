#!/bin/bash

# Rename JPG files by appending their creation date (e.g., photo.jpg → photo_20240115.jpg)
# Run this script in the directory containing JPG files you want to rename
# Usage: cd /path/to/your/photos && bash rename_photos.sh
# Or: bash /path/to/rename_photos.sh (while in target directory)
#
# Why I made it: I have photos/videos that reset their numbers back to DSC00001 for example.
# I use this to append dates to make them new again :D

for file in *.JPG *.jpg; do
    if [ -f "$file" ]; then
        date=$(mdls -name kMDItemContentCreationDate -raw "$file")
        if [ "$date" != "(null)" ] && [ -n "$date" ]; then
            formatted_date=$(echo "$date" | awk '{print $1}' | tr -d '-')
            name="${file%.*}"
            ext="${file##*.}"
            new_name="${name}_${formatted_date}.${ext}"
            if [ "$file" != "$new_name" ]; then
                mv "$file" "$new_name"
                echo "Renamed: $file -> $new_name"
            fi
        else
            echo "No date found for: $file"
        fi
    fi
done
