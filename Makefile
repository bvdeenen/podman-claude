.phony: all clean

all: podman-ai podman-ai-go

podman-ai: Dockerfile
	podman build -t $@ . && touch $@

podman-ai-go: Dockerfile-go podman-ai
	podman build -f $< -t $@ . && touch $@

clean:
	rm -f podman-ai podman-ai-go
