FROM apache/spark:3.5.2

USER root
RUN mkdir -p /opt/spark/conf /opt/spark/logs /spark-events && \
    chmod -R 777 /opt/spark/conf /opt/spark/logs /spark-events

ENV CONDA_DIR=/opt/conda
RUN curl -L -o /tmp/miniforge.sh \
    https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Linux-x86_64.sh \
    && bash /tmp/miniforge.sh -b -p $CONDA_DIR \
    && rm -f /tmp/miniforge.sh \
    && $CONDA_DIR/bin/conda clean -a -y

RUN $CONDA_DIR/bin/conda create -y -n py311 python=3.11 pip \
    && $CONDA_DIR/bin/conda clean -a -y

ENV PYSPARK_PYTHON=$CONDA_DIR/envs/py311/bin/python
ENV PYSPARK_DRIVER_PYTHON=$CONDA_DIR/envs/py311/bin/python
ENV PATH=$CONDA_DIR/envs/py311/bin:$PATH

RUN ln -sf $CONDA_DIR/envs/py311/bin/python /usr/local/bin/python \
    && ln -sf $CONDA_DIR/envs/py311/bin/python /usr/local/bin/python3

RUN chmod -R 777 /opt/spark/conf /opt/spark/logs

USER 185