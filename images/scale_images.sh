#!/bin/bash -x



for i in *.jpg *.png
do
  OUTFILE=small/$i
  if [ ! -e $OUTFILE ]
  then
    convert -resize 20% $i $OUTFILE
  fi

  OUTFILE=tiny/$i
  if [ ! -e $OUTFILE ]
  then
    convert -resize 10% $i $OUTFILE
  fi

  OUTFILE=medium/$i
  if [ ! -e $OUTFILE ]
  then
    convert -resize 50% $i $OUTFILE
  fi
done


echo Run this if you need to put stuff into the wiki
echo 'for i in *20140413*.jpg; do echo "[![Parts](images/tiny/$i)](images/$i)"; done'

