if [ $(echo $1 | wc -c) -eq 1 ]; then
	printf "This script was written to copy to filesystems with stricter filename limitations\nYou can input four strings\n\tfirst is the list of characters that are banned on the destination filesystem\n\tsecond is the replacements for each consecutive characters in the first string\nalso if the second string is shorter, banned characters without replacements will be replaced with the last character on the second string.\n\tthe last two strings are the input and output paths, respectively\n"
	exit
fi

if [ $(echo $2 | wc -c) -eq 1 ]; then
	printf "This script was written to copy to filesystems with stricter filename limitations\nYou can input four strings\n\tfirst is the list of characters that are banned on the destination filesystem\n\tsecond is the replacements for each consecutive characters in the first string\nalso if the second string is shorter, banned characters without replacements will be replaced with the last character on the second string.\n\tthe last two strings are the input and output paths, respectively\n"
	exit
fi

if [ $(echo $3 | wc -c) -eq 1 ]; then
	printf "This script was written to copy to filesystems with stricter filename limitations\nYou can input four strings\n\tfirst is the list of characters that are banned on the destination filesystem\n\tsecond is the replacements for each consecutive characters in the first string\nalso if the second string is shorter, banned characters without replacements will be replaced with the last character on the second string.\n\tthe last two strings are the input and output paths, respectively\n"
	exit
fi

if [ $(echo $4 | wc -c) -eq 1 ]; then
	printf "This script was written to copy to filesystems with stricter filename limitations\nYou can input four strings\n\tfirst is the list of characters that are banned on the destination filesystem\n\tsecond is the replacements for each consecutive characters in the first string\nalso if the second string is shorter, banned characters without replacements will be replaced with the last character on the second string.\n\tthe last two strings are the input and output paths, respectively\n"
	exit
fi

rm .copy-mindful.tmpcommands &> /dev/null
touch .copy-mindful.tmpcommands
chmod +x .copy-mindful.tmpcommands

echo "echo \$1 |" >> .copy-mindful.tmpcommands

count=1
while [ $count -le $(echo $1 | wc -L) ]; do
	if [ $count -ge $(echo $2 | wc -L) ]; then
		echo "tr \\""$(echo ${1:$((count - 1))} | grep -o '-e^.')"" ""\\$(echo ${2:$(($(echo $2 | wc -L) - 1))} | grep -o '-e^.')"" |" >> .copy-mindful.tmpcommands
	else
		echo "tr \\""$(echo ${1:$((count - 1))} | grep -o '-e^.')"" ""\\$(echo ${2:$((count - 1))} | grep -o '-e^.')"" |" >> .copy-mindful.tmpcommands
	fi
	((count++))
done

echo "cat" >> .copy-mindful.tmpcommands

touch .copy-mindful.tmp

find $3 -type f | nl -w1 -s: > .copy-mindful.tmp
ceil=$(cat .copy-mindful.tmp| wc -l)

count=1
while [ $count -le $ceil ]; do
	s=$(cat .copy-mindful.tmp| grep "-e^$count:.*$")
	s=${s:$(echo $count | wc -c)}
	d=${s:$(echo $3 | wc -c)}
	d="$(./.copy-mindful.tmpcommands "$d")"
	printf "$s\t\t\t\t\t\t$4\n"
	mkdir-from-path "$d" "$4"
	cp "$s" "$4/""$d"
	((count++))
done

rm .copy-mindful.tmp
rm .copy-mindful.tmpcommands

exit
