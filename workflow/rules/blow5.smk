rule bluecrab_p2s:
    input:
        "resources/pod5/{exp_id}.pod5"
    output:
        temp("resources/blow5/{exp_id}.blow5")
    params:
        bluecrab_path = config["BLUECRAB_PATH"]
    threads: 12
    shell:
        "{params.bluecrab_path} p2s -p 4 -t 8 {input} -o {output}"


rule slow5tools_degrade:
    input:
        "resources/blow5/{exp_id}.blow5"
    output:
        "resources/blow5/{exp_id}_degraded.blow5"
    params:
        bits = config["BITS_DEGRADE"]
    threads: 24
    conda: "../envs/slow5tools.yaml"
    shell:
        "slow5tools degrade {input} -b {params.bits} -t {threads} -o {output}"


rule md5sum_blow5:
    input:
        expand("resources/blow5/{experiment_id}_degraded.blow5",
            experiment_id=EXPIDS_COMP)
    output:
        "resources/blow5/blow5.md5"
    shell:
        "md5sum {input} > {output}"
