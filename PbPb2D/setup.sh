#!/bin/bash
for i in {0..99}
do
	mkdir $i
	cp runsmashtemplate.sh $i/runsmash.sh
	cp smashtemplate.yaml $i/smashtemplate.yaml
	cd $i
	cd ..
done


chmod +x */runsmash.sh