#!/bin/bash

case $1 in
	Apples) # menu 1
		echo -e "Pink Lady\nFuji\nGala"
		;;

	Pears) # menu 2
		echo -e "Conference\nBartlett\nComice"
		;;

	Bananas) # menu 3
		echo -e "Cavendish\nPisang Raja\nBurro"
		;;

	*)
		if [ "$1" = "" ]; then
			echo -e "Apples\nPears\nBananas"
		fi
		;;
esac