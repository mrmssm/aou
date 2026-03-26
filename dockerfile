FROM condaforge/mambaforge:latest

ENV DEBIAN_FRONTEND=noninteractive

RUN mamba create -y -n tfgpu -c conda-forge -c bioconda \
    python=3.10.* \
    tensorflow==2.12.* \
    cudatoolkit==11.8 \
    "cudnn>=8.6,<9" \
    scikit-learn>=1.2.0 \
    numpy>=1.16.0 \
    click \
    attrs \
    pip && \
    mamba clean -afy

SHELL ["/bin/bash", "-lc"]

RUN source /opt/conda/etc/profile.d/conda.sh && \
    conda activate tfgpu && \
    python -m pip install --no-cache-dir \
      tensorflow-text==2.12.0 \
      keras-tuner==1.3.5 \
      keras-nlp==0.6.1 \
      "polars[numpy]==0.17.*"

ENV PATH=/opt/conda/envs/tfgpu/bin:$PATH

CMD ["/bin/bash"]
