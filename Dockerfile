FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:12c8aa5c2024a14dbf42f4a7cf5f6c30dc63f891db651b782edbd1fa0f825ea8 AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:17e1ec3f9be05468723aa7a8402bd9816545775fcf1dd28fd77beeac6dce4ad6
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
