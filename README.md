# ONT Preprocessing
Simple snakemake pipeline for preprocessing of ONT data. Supports the following:

- merging [pod5](https://github.com/nanoporetech/pod5-file-format) directories into a single file per run
- basecalling
- lossy compression using [slow5-tools](https://github.com/hasindu2008/slow5tools) (optional)
- hashing of output files using md5sums

## Quickstart

Simply adjust config.yaml and config.csv in the config/ diorectory and link/move the folders containing the pod5 files from MinKNOW to resources/pod5/.

The following rules are available using snakemake:

```
basecall_all
basecall_degraded_all
merge_all
degrade_all
```

## Software dependencies
Needs [snakemake](https://snakemake.readthedocs.io/en/stable/) to be installed. If not using lossy compression, [dorado](https://github.com/nanoporetech/dorado/) needs to be available, else [blue-crab](https://github.com/Psy-Fer/blue-crab) and [slow5-dorado](https://github.com/hiruna72/slow5-dorado).

## Metadata
See the [ENA metadata guide](https://ena-docs.readthedocs.io/en/latest/submit/general-guide/metadata.html) for inspiration.
