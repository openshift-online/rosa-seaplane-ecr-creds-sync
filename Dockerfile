FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:32ec67b9a459fc53c73a08a8a43ac4e63be36570e8a6183506da93d1eb74a5ee AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:8535aedce50e370dce851afcdd8c70b994a7ecbbce71c322ac392ba7ab6e2b6d
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
