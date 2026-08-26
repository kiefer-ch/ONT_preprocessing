__author__ = "Christoph Engelhard"
__email__ = "ChristophEngelhard@bundeswehr.org"


import pandas as pd


# configuration
configfile: "config/config.yaml"

COLDATA = pd.read_csv(config["COLFILE"])
RUNIDS = COLDATA["run_id"].to_list()
RUNIDS_FULL = COLDATA[~COLDATA["use_slow5"]]["run_id"].to_list()
RUNIDS_COMP = COLDATA[COLDATA["use_slow5"]]["run_id"].to_list()
EXPIDS = COLDATA["experiment_id"].to_list()
EXPIDS = list(dict.fromkeys(EXPIDS)) # only unique values
EXPIDS_COMP = COLDATA[COLDATA["use_slow5"]]["experiment_id"].to_list()
EXPIDS_COMP = list(dict.fromkeys(EXPIDS_COMP)) # only unique values


# all rules
rule merge_all:
    input:
        "resources/pod5/pod5.md5"


rule degrade_all:
    input:
        "resources/blow5/blow5.md5"


rule basecall_all:
    input:
        "resources/ubam/ubam.md5"


# global wildcard constraints
wildcard_constraints:
    run_id = '|'.join(RUNIDS),
    exp_id = '|'.join(EXPIDS)


# include
include: "workflow/rules/pod5.smk"
include: "workflow/rules/blow5.smk"
include: "workflow/rules/dorado.smk"
