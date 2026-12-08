# SpreadsheetBench 2 Verified, upstream revision 3f71185636520f659f1edf303bd1b4d5451bb46b.
FROM python:3.14.8-slim-trixie@sha256:fbecd461fc72d21b2143c6eaba25143738079154a6d0ea3da3aec724f50eed4a

ENV TZ=Etc/UTC \
    PATH="$PATH:/root/.local/bin" \
    SSB_RECALC_IN_IMAGE=1

# Keep the solver's common shell, build and image tools, and Calc's headless libraries and fonts.
RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential bzip2 ca-certificates curl file git imagemagick openssh-client patch procps unzip wget xz-utils \
        fontconfig fonts-dejavu fonts-liberation libcairo2 libcups2t64 libdbus-1-3 \
        libfreetype6 libgl1 libglib2.0-0t64 libice6 libkrb5-3 liblcms2-2 libnspr4 libnss3 libsm6 \
        libx11-6 libx11-xcb1 libxcb1 libxext6 libxi6 libxinerama1 libxml2 libxrandr2 libxrender1 libxslt1.1 \
    && rm -rf /var/lib/apt/lists/*

RUN PIP_NO_CACHE_DIR=1 pip install \
        pipx==1.17.12 flake8==7.4.1 numpy==2.5.3 pandas==3.0.6 matplotlib==3.11.2 \
        xlsxwriter==3.2.9 tqdm==4.70.1 openpyxl==3.1.5 et_xmlfile==2.0.0 openai==3.26.0 pillow==12.3.0 \
    && PIP_NO_CACHE_DIR=1 pipx install swe-rex==1.4.0

# Install the complete upstream LibreOffice distribution, including its Python/UNO bridge.
ARG LO_BUILD=26.8.1.1
ARG LO_SHA256=30903df3b9f61360d9660cd707de48cd2831469114492a5008ed58a0ac77d044
RUN set -eu; \
    test "$(dpkg --print-architecture)" = amd64; \
    curl -fsSL --retry 3 -o /tmp/lo.tgz "https://downloadarchive.documentfoundation.org/libreoffice/old/${LO_BUILD}/deb/x86_64/LibreOffice_${LO_BUILD}_Linux_x86-64_deb.tar.gz"; \
    echo "${LO_SHA256}  /tmp/lo.tgz" | sha256sum -c -; \
    mkdir /tmp/lo; \
    tar -xzf /tmp/lo.tgz -C /tmp/lo --strip-components=1; \
    dpkg -i /tmp/lo/DEBS/*.deb; \
    rm -rf /tmp/lo /tmp/lo.tgz; \
    ln -s /opt/libreoffice26.8/program/soffice /usr/local/bin/soffice; \
    ln -s /opt/libreoffice26.8/program/soffice /usr/local/bin/libreoffice; \
    soffice --headless --version | grep -F "LibreOffice ${LO_BUILD} "; \
    /opt/libreoffice26.8/program/python -c 'import uno'; \
    printf 'a,b\n1,2\n' > /tmp/smoke.csv; \
    soffice -env:UserInstallation=file:///tmp/lo-smoke --headless --convert-to xlsx --outdir /tmp /tmp/smoke.csv; \
    python -c "import openpyxl; assert openpyxl.__version__ == '3.1.5'; assert openpyxl.load_workbook('/tmp/smoke.xlsx').active.max_row == 2"; \
    rm -rf /tmp/lo-smoke /tmp/smoke.csv /tmp/smoke.xlsx

ARG UPSTREAM_REV=3f71185636520f659f1edf303bd1b4d5451bb46b
RUN set -eu; \
    for tool in view_xlsx submit; do \
        curl -fsSL --retry 3 -o "/usr/local/bin/$tool" "https://raw.githubusercontent.com/RUCKBReasoning/SpreadsheetBench-2/${UPSTREAM_REV}/SWE-agent/tools/$tool/bin/$tool"; \
    done; \
    echo '0a9205693057cd8e9e6ca8b14e3cfd7065b33576b15e805f0e21ad9b2df58f33  /usr/local/bin/view_xlsx' | sha256sum -c -; \
    echo '7d089130a3063c01eaa09ab086a89bec09612a40252ad07167dd0e9b144f48e8  /usr/local/bin/submit' | sha256sum -c -; \
    chmod 755 /usr/local/bin/view_xlsx /usr/local/bin/submit; \
    useradd -m -s /bin/bash agent; \
    install -d -o agent -g agent /mnt/spreadsheet_data /mnt/spreadsheet_output

WORKDIR /
SHELL ["/bin/bash", "-c"]
