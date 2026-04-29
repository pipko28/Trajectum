#!/bin/bash
set -e

#set job id for each directory 
JOBID=$1

#set up te environment for smash
source /cvmfs/alice.cern.ch/etc/login.sh
source /cvmfs/sft.cern.ch/lcg/views/setupViews.sh LCG_104 x86_64-el9-gcc12-opt
source /cvmfs/sft.cern.ch/lcg/releases/MCGenerators/rivet/3.1.8-79cbb/x86_64-el9-gcc12-opt/rivetenv.sh
export PKG_CONFIG=/usr/bin/pkg-config
export LD_LIBRARY_PATH=/project/alice/trajectum_codes/LHAPDF-6.5.5/build/lib/:/project/alice/trajectum_codes/pythia8315/lib/:/project/alice/trajectum_codes/gemini_2026.3.13/install/lib/:/project/alice/trajectum_codes/fastjet-3.5.1/build/lib/:$LD_LIBRARY_PATH
export GINPUT=/project/alice/trajectum_codes/gemini_2026.3.13/install/share/gemini/

#extra sourcing needed for smash
source /cvmfs/sft.cern.ch/lcg/releases/MCGenerators/rivet/3.1.8-79cbb/x86_64-el9-gcc12-opt/rivetenv.sh 
source /cvmfs/sft.cern.ch/lcg/views/setupViews.sh LCG_104 x86_64-el9-gcc12-opt

#run SMASH
/data/alice/kpipal/trajectum_new/PIPELINE/runsmashall.sh "$JOBID"

