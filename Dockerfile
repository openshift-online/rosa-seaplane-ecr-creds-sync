FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:7b3cbc98f4c75f1c55f63e947fbbf43cb42ec9fae1db40d7adc2119c7a89195c AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:63fce3167608bd89f010d081244e98560794c531ba1bd26967d2d6f9af6e5bbf
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
