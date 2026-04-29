#!/bin/bash
set -e
BASE=/data/alice/kpipal/trajectum_new/PIPELINE
MERGED=$BASE/merged

# Merge afterburned files
cat $BASE/{0..99}/PbPb.afterburned > $MERGED/PbPb.afterburned

# Merge bypass files
cat $BASE/{0..99}/PbPb.bypass > $MERGED/PbPb.bypass

# Merge photons
cat $BASE/{0..99}/PbPb.photons > $MERGED/PbPb.photons

# Merge geometry
cat $BASE/{0..99}/PbPb.geometry > $MERGED/PbPb.geometry

# Merge auxiliary files
cat $BASE/{0..99}/PbPb.extra > $MERGED/PbPb.extra

# Environment for analyze
source /cvmfs/alice.cern.ch/etc/login.sh
source /cvmfs/sft.cern.ch/lcg/views/setupViews.sh LCG_104 x86_64-el9-gcc12-opt
source /cvmfs/sft.cern.ch/lcg/releases/MCGenerators/rivet/3.1.8-79cbb/x86_64-el9-gcc12-opt/rivetenv.sh

export PKG_CONFIG=/usr/bin/pkg-config
export LD_LIBRARY_PATH=/project/alice/trajectum_codes/LHAPDF-6.5.5/build/lib/:\
/project/alice/trajectum_codes/pythia8315/lib/:\
/project/alice/trajectum_codes/gemini_2026.3.13/install/lib/:\
/project/alice/trajectum_codes/fastjet-3.5.1/build/lib/:$LD_LIBRARY_PATH

export GINPUT=/project/alice/trajectum_codes/gemini_2026.3.13/install/share/gemini/

/data/alice/kpipal/trajectum_new/PIPELINE/merged/analysis.sh
