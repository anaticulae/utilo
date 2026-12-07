# =============================================================================
# C O P Y R I G H T
# -----------------------------------------------------------------------------
# Copyright (c) 2022-2023 by Helmut Konrad Schewe. All rights reserved.
# This file is property of Helmut Konrad Schewe. Any unauthorized copy,
# use or distribution is an offensive act against international law and may
# be prosecuted under federal law. Its content is company confidential.
# =============================================================================

FROM ghcr.io/anaticulae/baw:v1.90.5-5-g5786f27

WORKDIR /var/install

COPY pyproject.toml LICENSE README .

# TODO: REMOVE LATER?
RUN git config --global --add safe.directory /var/workdir

RUN pip install .[dev]
RUN pip install .

COPY . /var/install

RUN pip install .

WORKDIR /var/workdir

ENTRYPOINT ["sh", "-c"]
