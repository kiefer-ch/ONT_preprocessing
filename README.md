# ONT Preprocessing
Simple snakemake pipeline for preprocessing of ONT data. Supports the following:

- merging pod5 directories into a single file per run
- basecalling
- lossy compression using slow5-tools (optional)
- hashing of output files

## Configuration
Simply adjust config.yaml and config.csv in the config/ diorectory.

## Software dependencies
Needs snakemake to be installed. If not using lossy compression, dorado needs to be available, else blue-crab and slow5-dorado.

## Metadata
See the [ENA metadata guide](https://ena-docs.readthedocs.io/en/latest/submit/general-guide/metadata.html) for inspiration.