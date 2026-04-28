rule bluecrab_p2s:
    input:
        "resources/pod5/{run_id}.pod5"
    output:
        temp("resources/blow5/{run_id}.blow5")
    params:
        bluecrab_path = config["BLUECRAB_PATH"]
    threads: 12
#    conda: "../envs/bluecrab.yaml"
    shell:
        "{params.bluecrab_path} p2s -p 4 -t 8 {input} -o {output}"


rule slow5tools_degrade:
    input:
        "resources/blow5/{run_id}.blow5"
    output:
        "resources/blow5/{run_id}_degraded.blow5"
    params:
        bits = 3
    threads: 12
    conda: "../envs/slow5tools.yaml"
    shell:
        "slow5tools degrade {input} -b {params.bits} -t {threads} -o {output}"


rule md5sum_blow5:
    input:
        expand("resources/blow5/{run_id}_degraded.blow5",
            run_id=RUNIDS)
    output:
        "resources/blow5/blow5_degraded.md5"
    shell:
        "md5sum {input} > {output}"
