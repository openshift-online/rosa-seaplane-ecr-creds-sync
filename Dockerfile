FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:14164c3643a04ddf8bc2f1193e316d84f80d675a53894fa5fd0563253f34fb1a AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:2b5aba77b1f249f939e8887553291ce5c4222d2b45304c1fec0888909299ac9b
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
