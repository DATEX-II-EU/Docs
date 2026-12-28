#!/usr/bin/bash
for dir in */; 
  do
    cd $dir
    echo "$dir"
	FILES=""
	FILES=*.rst
	for f in $FILES
	  do
	   filename="${f%.*}"
  	   echo "$filename"
	   pandoc $f -f rst -t gfm -o $filename.md
	done
    cd ..
done
FILES=""
FILES=*.rst
for f in $FILES
  do
   filename="${f%.*}"
   echo "$filename"
   pandoc $f -f rst -t gfm -o $filename.md
done