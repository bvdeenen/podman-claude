FROM docker.io/library/node:alpine

RUN adduser -D bvdeenen
RUN apk add bash curl git make
USER bvdeenen
WORKDIR /home/bvdeenen
COPY git/ .

RUN curl -fsSL https://claude.ai/install.sh | bash
RUN mkdir podman-ai
WORKDIR /home/bvdeenen/podman-ai
CMD sleep 100000d

