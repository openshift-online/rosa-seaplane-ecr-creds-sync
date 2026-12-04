FROM registry.access.redhat.com/hi/go:latest-fips-builder@sha256:e7aac04242bff407464f1458ab77edf1ba582f07c6a6505fe7cd34556290da27 AS build
WORKDIR /src/ecr-creds-sync
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /tmp/ecr-creds-sync ./cmd/ecr-creds-sync

FROM registry.access.redhat.com/hi/go:latest-fips@sha256:7d1a3ba53fcdae6bd780409158a12fac79ff504126b70d8ec920f9635d5df5e1
COPY --from=build /tmp/ecr-creds-sync /usr/local/bin/ecr-creds-sync
USER 65532
ENTRYPOINT ["/usr/local/bin/ecr-creds-sync"]
