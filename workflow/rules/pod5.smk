rule pod5_merge:
    input:
        "resources/input/{exp_id}"
    output:
        "resources/pod5/{exp_id}.pod5"
    conda: "../envs/pod5.yaml"
    shell:
        "pod5 merge {input}/*.pod5 -o {output}"


rule md5sum_pod5:
    input:
        expand("resources/pod5/{exp_id}.pod5",
            exp_id=EXPIDS)
    output:
        "resources/pod5/pod5.md5"
    shell:
        "md5sum {input} > {output}"
