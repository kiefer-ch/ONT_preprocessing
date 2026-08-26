def get_pod5_dir(wildcards):
    directory = COLDATA.loc[COLDATA["experiment_id"] == wildcards.experiment_id, "input_dir"]
    directory = directory.to_list()
    return directory


rule pod5_merge:
    input:
        get_pod5_dir
    output:
        "resources/pod5/{experiment_id}.pod5"
    threads: 4
    conda: "../envs/pod5.yaml"
    shell:
        "pod5 merge -t {threads} -o {output} {input}/*.pod5"


rule md5sum_pod5:
    input:
        expand("resources/pod5/{experiment_id}.pod5",
            experiment_id=EXPIDS)
    output:
        "resources/pod5/pod5.md5"
    shell:
        "md5sum {input} > {output}"
