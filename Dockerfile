FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:05654f7c64ea3ef8d095cfe3b83919f0a9ace891d939cddd3e6ffdaebfa40437 AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:a08d8e8bf06c9f944d2cf0e21f1f2ebe966f809de5e83dbac6036d94831e1c97
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
