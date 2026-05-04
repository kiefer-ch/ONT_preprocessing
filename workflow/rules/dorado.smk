def get_model(wildcards):
    model = COLDATA.loc[COLDATA["run_id"] == wildcards.run_id, "dorado_model"]
    model = model.to_list()
    return model


def get_dorado_input(wildcards):
    exp_id = COLDATA.loc[COLDATA["run_id"] == wildcards.run_id, "experiment_id"]
    exp_id = exp_id.to_list()[0]
    pod5_file = "resources/pod5/{}.pod5".format(exp_id)
    return pod5_file


rule dorado_basecaller:
    input:
        get_dorado_input
    output:
        "resources/dorado/{run_id}_unmapped.bam"
    log:
        "log/dorado/{run_id}.log"
    params:
        dorado_path = config["DORADO_PATH"],
        model = get_model,
        models_directory = config["MODELS_DIR"],
        gpu_id = config["GPU_ID"],
        qscore = config["MIN_Q"]
    threads: 2
    resources:
        gpu = 1
    shell:
        "{params.dorado_path} basecaller \
            -x cuda:{params.gpu_id} \
            --models-directory {params.models_directory} \
            --min-qscore {params.qscore} \
            {params.model} \
            {input} > {output} \
            2> {log}"


rule md5sum_dorado:
    input:
        expand("resources/dorado/{run_id}_unmapped.bam",
            run_id=RUNIDS)
    output:
        "resources/dorado/ubam.md5"
    shell:
        "md5sum {input} > {output}"


def get_sl5dorado_input(wildcards):
    exp_id = COLDATA.loc[COLDATA["run_id"] == wildcards.run_id, "experiment_id"]
    exp_id = exp_id.to_list()[0]
    pod5_file = "resources/blow5/{}_degraded.blow5".format(exp_id)
    return pod5_file


rule sl5dorado_basecaller:
    input:
        get_sl5dorado_input
    output:
        "resources/dorado/{run_id}_degraded_unmapped.bam"
    params:
        dorado_path = config["SLOW5_DORADO_PATH"],
        model = get_model,
        models_directory = config["MODELS_DIR"],
        gpu_id = config["GPU_ID"],
        qscore = config["MIN_Q"]
    threads: 2
    resources:
        gpu = 1
    shell:
        "{params.dorado_path} basecaller \
            -x cuda:{params.gpu_id} \
            --models-directory {params.models_directory} \
            --min-qscore {params.qscore} \
            {params.model} \
            {input} > {output}"


rule md5sum_dorado_degraded:
    input:
        expand("resources/dorado/{run_id}_degraded_unmapped.bam",
            run_id=RUNIDS)
    output:
        "resources/dorado/ubam_degraded.md5"
    shell:
        "md5sum {input} > {output}"
