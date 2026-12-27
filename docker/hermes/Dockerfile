# The tag is pinned because the patches in configuration/patches only fit the version
# they were written for. Raise it here and in the image tag of the compose file.
FROM nousresearch/hermes-agent:v0.23.1

# Discord voice needs the system Opus library, which the upstream image does not include.
RUN apt-get update && apt-get install -y --no-install-recommends libopus0 \
    && rm -rf /var/lib/apt/lists/*
