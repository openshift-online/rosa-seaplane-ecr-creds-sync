FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:384ffc9909ee6f58ac8679053f5451012c76e50a96badb20d86081fdb3ea98ba AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:d9a6d3fc4c9675d8bf1c2106d916ce6192f79c870d2a694786db550fa35d6250
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
