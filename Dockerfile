FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:2606e93f3892429f20cab5bc52d2e81cdaaa98553fcec5fcc7c054dcdf51c08c AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:97cc3df738d26c0da45ead59d4b83f143264fc4450926ceca4dfce770b39b4f6
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
