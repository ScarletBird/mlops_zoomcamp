# sistema base
FROM docker.io/library/ubuntu:24.04
# ferramentas do sistema (libgomp1 é usada por libs de ML)
RUN apt-get update && apt-get install -y ca-certificates curl git libgomp1
# copia o uv da imagem oficial
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/
# versão do Python e onde guardar Python e ambiente virtual
ENV UV_PYTHON=3.12 \
    UV_PYTHON_INSTALL_DIR=/opt/python \
    UV_PROJECT_ENVIRONMENT=/opt/venv
RUN uv python install
# pasta onde você vai trabalhar
WORKDIR /workspace
