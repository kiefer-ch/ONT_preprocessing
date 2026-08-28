def get_pod5_file(wildcards):
    experiment_id = COLDATA.loc[COLDATA["run_id"] == wildcards.run_id, "experiment_id"]
    experiment_id = experiment_id.to_list()[0]
    use_slow5 = COLDATA.loc[COLDATA["run_id"] == wildcards.run_id, "use_slow5"]
    use_slow5 = use_slow5.to_list()[0]
    if use_slow5:
        pod5_file = "resources/blow5/" + experiment_id + "_degraded.blow5"
    else:
        pod5_file = "resources/pod5/" + experiment_id + ".pod5"
    return pod5_file


def get_model(wildcards):
    model = COLDATA.loc[COLDATA["run_id"] == wildcards.run_id, "dorado_model"]
    model = model.to_list()[0]
    version = COLDATA.loc[COLDATA["run_id"] == wildcards.run_id, "dorado_model_version"]
    version = version.to_list()[0]
    modifications = COLDATA.loc[COLDATA["run_id"] == wildcards.run_id, "dorado_model_modifications"]
    modifications = modifications.to_list()[0]
    full_model = model + "@v" + version + "," + modifications
    return full_model


def get_dorado_version(wildcards):
    dorado_version = COLDATA.loc[COLDATA["run_id"] == wildcards.run_id, "dorado_version"]
    dorado_version = dorado_version.to_list()
    return dorado_version


def get_dorado(wildcards):
    use_slow5 = COLDATA.loc[COLDATA["run_id"] == wildcards.run_id, "use_slow5"]
    use_slow5 = use_slow5.to_list()[0]
    if use_slow5:
        dorado = "slow5-dorado"
    else:
        dorado = "dorado"
    return dorado


rule dorado_basecaller:
    input:
        get_pod5_file
    output:
        "resources/ubam/{run_id}_unmapped.bam"
    log:
        "log/dorado/{run_id}.log"
    params:
        dorado = get_dorado,
        dorado_version = get_dorado_version,
        model = get_model,
        models_directory = config["MODELS_DIR"],
        gpu_id = config["GPU_ID"],
        qscore = config["MIN_Q"]
    threads: 2
    resources:
        gpu = 1
    shell:
        "{params.dorado}_{params.dorado_version} basecaller \
            -x cuda:{params.gpu_id} \
            --models-directory {params.models_directory} \
            --min-qscore {params.qscore} \
            {params.model} \
            {input} > {output} \
            2> {log}"


rule md5sum_ubam:
    input:
        expand("resources/ubam/{run_id}_unmappep.bam",
            run_id=RUNIDS)
    output:
        "resources/ubam/ubam_dorado.md5"
    shell:
        "md5sum {input} > {output}"