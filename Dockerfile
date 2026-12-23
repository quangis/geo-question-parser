FROM python:3.15-slim-trixie
RUN pip install -U pip setuptools wheel
RUN pip install spacy==3.8.21 antlr4-python3-runtime==4.9.3 word2number==1.1 pyzmq==27.3.0
RUN python3 -m spacy download -D en_core_web_sm-3.8.0
WORKDIR /geo-question-parser
COPY ./ /geo-question-parser/
ENV INST_COUNT=7
ENV FRONT_PORT=5570
ENTRYPOINT ["python", "asyncWorker.py"]