ARG WORKSPACE=/opt/workspace

FROM debian:13.4-slim AS build

SHELL ["bash", "-c"]

RUN <<EOF
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

apt-get --yes update
apt-get --yes install --no-install-recommends \
    ca-certificates \
    lmodern \
    pandoc \
    texlive-lang-european \
    texlive-latex-base \
    texlive-latex-extra \
    texlive-plain-generic \
    texlive-xetex

rm -rf /var/lib/apt/lists/*
EOF

RUN <<EOF
set -euo pipefail

groupadd --gid=150 debian
useradd --uid=150 --gid=150 --shell=/bin/bash --create-home debian
EOF

ARG WORKSPACE

RUN --mount=type=bind,target=/tmp/build-context <<EOF
set -euo pipefail

mkdir --parents "${WORKSPACE}"
cp -r /tmp/build-context/src "${WORKSPACE}"
mkdir --parents "${WORKSPACE}/build"
chown -R debian:debian "${WORKSPACE}"
EOF

USER debian
WORKDIR "${WORKSPACE}"

RUN <<EOF
set -euo pipefail

mkdir -p build
find src -type f -name "*.md" -print0 | while IFS= read -r -d '' file; do
    file_dir="$(dirname "${file}")"
    output="build/$(basename "${file%.md}").pdf"
    pandoc --citeproc --resource-path="${file_dir}" -f markdown -t pdf -o "${output}" "${file}"
done
EOF

FROM scratch

ARG WORKSPACE

COPY --from=build "${WORKSPACE}/build/" /
