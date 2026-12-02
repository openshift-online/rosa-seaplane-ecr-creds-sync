FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:1d73eb7e04c188817c821b47b20534dcc3adf87afc8cff7957d7af97fae8b61c AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:a4965edfd73a17727ca3af3c694a69ae7cd27e200373b146e19b8a472384f73e
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
