i=1
pussy=$(cat $1 | wc -l)
while [ $i -le $pussy ]; do
	SMEX=$(cat $1 | nl -ba -w1 -s: | grep -e^$i:.*$)
	SMEX=${SMEX:$(echo $i | wc -c)}
	trackname=$(echo $SMEX | grep -E -o '-e[^/]*\.[[:alnum:]]*$')
	trackname=$(echo $trackname | head -c $(($(echo $trackname | wc -c ) - $(echo $trackname | grep -E -o '-e\.[[:alnum:]]*$' | wc -c))))
	ffmpeg -i "$SMEX"  -acodec alac -vcodec copy "$3""$trackname"'.m4a'
	((i++))
done

rm $1
