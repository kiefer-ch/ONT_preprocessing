__author__ = "Christoph Engelhard"
__email__ = "ChristophEngelhard@bundeswehr.org"


import pandas as pd


# configuration
configfile: "config/config.yaml"

COLDATA = pd.read_csv(config["COLFILE"])
RUNIDS = COLDATA["run_id"].to_list()
EXPIDS = COLDATA["experiment_id"].to_list()
EXPIDS = list(dict.fromkeys(EXPIDS))


# all rules
rule merge_all:
    input:
        "resources/pod5/pod5.md5"


rule degrade_all:
    input:
        "resources/pod5/pod5.md5",
        "resources/blow5/blow5_degraded.md5"


rule basecall_all:
    input:
        "resources/pod5/pod5.md5",
        "resources/dorado/ubam.md5"


rule basecall_degraded_all:
    input:
        "resources/pod5/pod5.md5",
        "resources/blow5/blow5_degraded.md5",
        "resources/dorado/ubam_degraded.md5"


# global wildcard constraints
wildcard_constraints:
    run_id = '|'.join(RUNIDS),
    exp_id = '|'.join(EXPIDS)


# include
include: "workflow/rules/pod5.smk"
include: "workflow/rules/blow5.smk"
include: "workflow/rules/dorado.smk"
