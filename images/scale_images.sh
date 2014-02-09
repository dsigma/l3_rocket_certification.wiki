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
