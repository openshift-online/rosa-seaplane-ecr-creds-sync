FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:b1b67dee715182667391b1dd518a3935a95f2360fd96fc633d34a410bd592e1e AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:8b12bb2deb739c6d7e69aeccb4d2b2ff4a9c5768d92d48b379e5cc94ec08097f
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
