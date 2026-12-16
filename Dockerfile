FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:0aa5e347a94da588cfc101b33e89722b48b76895c18e5140ea89e2e842bfdf29 AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:800d4a06d6747e1eda522acff81cf8e3ac45419ef7907412994a8442a01f42b2
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
