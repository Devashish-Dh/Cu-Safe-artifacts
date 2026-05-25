#!/bin/bash

for currDir in *
do
    if [ "$currDir" = "util" ]; then
        continue
    fi

    echo $currDir
    if [ -d $currDir ]
	then
		cd $currDir
		pwd
		make clean
		make -B
		cd ..
    fi
done
