# A high statistics run in 2+1D

In this example, we show how one can generate a reasonably large dataset using up-to-date parameters. The oversampling settings have been chosen so that the error bars are roughly equally sized independent of centrality.

## Assumed setup

In this example, we assume that *Trajectum* has been compiled as described in the main readme file. We will also assume that `LD_LIBRARY_PATH` has been properly set to include the `LHAPDF6` and `pythia8` locations, or that these libraries have been globally installed.

The scripts in this folder assume that the *Trajectum* executables are located at `../../src/` relative to this folder. If this is not the case, for instance because *Trajectum* is installed systemwide, remove the `../../src/` in the files `runall.sh` and `collectall.sh`, and remove the `../../../src/` in the file `analysistemplate.sh`, or replace these paths by the correct paths.

The location of `SMASH` is not hardcoded into the scripts; it is assumed that the environment variable `$SMASHLOCATION` points to the correct location. To set this environment variable, use

```
export SMASHLOCATION=/path/to/smash/
```

Here the trailing `/` is necessary for the script to function correctly. In case `SMASH` is globally installed, one can simply use

```
export SMASHLOCATION=
```

## Requirements

The script in this example uses the `screen` program. On Ubuntu this can be installed with

```
sudo apt install screen
```

With the standard settings supplied in this example, the requirements are as follows:

* Time: 12 hours on an intel i7-11800H (proportional to the number of events generated).
* Memory: 5.3 GB (proportional to the number of threads used).
* Storage: 34 GB (proportional to the number of events generated).

The settings mentioned here can be changed in the `general` section of `collision.par`.

## Generating the data

Generating the data consists of two steps. First one needs to set up the correct directory structure by executing `setup.sh`. Subsequently, execute `runall.sh`, which runs `collide`, `SMASH`, `analyze` and `collect` in succession, resulting in a data file named `PbPb.h5` appearing in this folder. If the events have already been generated, one can also run just `analyze` and `collect` by executing `runanalyzeandcollect.sh`. If you make changes to `collision.par` and want to re-run `collide` and `SMASH`, you must first clean up your existing events using `clean.sh`, after which you can execute `setup.sh` and `runall.sh` again.

## Plotting the results

The `2Dobservables.nb` notebook gives a good impression of the range of observables that one can compute with *Trajectum*, though it is not exhaustive. It can be opened in `Mathematica` (version 12 or higher). Due to its large size, the `PbPb.h5` file which is used by this notebook to generate the plots is not included, but it can be generated using the steps above. Alternatively, a precomputed `PbPb.h5` file can be found [here](https://www.dropbox.com/scl/fi/ze1rjcmlxje4q93bpx5wj/PbPb.h5?rlkey=v0rjillmwaq9gu9skzfjjh69h&st=akkzom2g&dl=1).

Note that all elements necessary to create the plots, including not just the data and the uncertainties, but also various labels, are included in the `PbPb.h5` file.
