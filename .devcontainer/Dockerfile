FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# python3 runs the Cline guard-rail hooks in .clinerules/hooks/
USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends python3 \
    && rm -rf /var/lib/apt/lists/*

USER vscode
WORKDIR /home/vscode

ENV ELAN_HOME="/home/vscode/.elan"
ENV PATH="/home/vscode/.elan/bin:${PATH}"

# Install elan (the Lean toolchain manager) without downloading a default version yet
RUN curl -sSf https://elan.lean-lang.org/elan-init.sh \
    | sh -s -- -y --default-toolchain none

# Pre-install the exact Lean 4 release pinned in your repo's lean-toolchain file
COPY --chown=vscode:vscode lean-toolchain /tmp/lean-toolchain
RUN TOOLCHAIN="$(tr -d '[:space:]' < /tmp/lean-toolchain)" \
    && elan toolchain install "${TOOLCHAIN}" \
    && elan default "${TOOLCHAIN}" \
    && rm /tmp/lean-toolchain
