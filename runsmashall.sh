#!/bin/bash

set -e

JOBID=$1

BASE=/data/alice/kpipal/trajectum_new/PIPELINE

cd $BASE/$JOBID

echo "Running SMASH in $(pwd)"
#run smash from all of the directories
./runsmash.sh
