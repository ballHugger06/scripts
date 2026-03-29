#!/bin/bash

if [ $(echo $1 | wc -c) -eq 1 ]; then
	printf 'first arguement is source directory, second is output directory and third is thread count\n'
	exit
fi

if [ $(echo $2 | wc -c) -eq 1 ]; then
	printf 'first arguement is source directory, second is output directory and third is thread count\n'
	exit
fi

if [ $(echo $3 | wc -c) -eq 1 ]; then
	printf 'first arguement is source directory, second is output directory and third is thread count\n'
	exit
fi

touch temporary
find $1 -type f | grep -E -n '-e^.*\.(flac|m4a|mp3)$' > temporary

i=1
while [ $i -le $3 ]; do
	touch temp$i
	((i++))
done

i=1
ceiling=$(cat temporary | wc -l)
while [ $i -le $ceiling ]; do
	j=$(($(($i % $3)) + 1))
	SMEX=$(cat temporary | grep -e^$i:.*$)
	SMEX=${SMEX:$(echo $i | wc -c)}
	echo $SMEX >> temp$j
	((i++))
done

i=1
while [ $i -le $3 ]; do
	./convert-thread.sh temp$i $1 $2 &
	((i++))
done

rm temporary
