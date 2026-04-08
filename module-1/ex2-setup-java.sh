#!/bin/bash
# Install java 25

echo "Installing Java..."
install_java="$(sudo apt install openjdk-25-jdk -y &>/dev/null)"

$install_java;

if [ $? -eq 0 ] ;
then
	java_version=$(java --version | head -n 1 | awk '{print $2}' | cut -d '.' -f 1)
	echo "$java_version"
	if [ $java_version -ge 11 ] ; then
		echo "Java version is 11 or newer"
		echo "Java was installed successful"
	else
		echo "Java version is older than 11"
	fi
else 
	echo "Something was wrong. Java was not installed"
fi
