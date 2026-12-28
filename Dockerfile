# syntax=docker/dockerfile:1

FROM --platform=$BUILDPLATFORM golang:1.27.5@sha256:3e9fdd830830e9c6005d172aefd8a14aa1fd193c9975c6cb244b7810173f6d1a AS build

ARG TARGETOS
ARG TARGETARCH

WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download

COPY . .

ARG VERSION=0.0.1-alpha
RUN CGO_ENABLED=0 GOOS="${TARGETOS:-linux}" GOARCH="${TARGETARCH:-$(go env GOARCH)}" go build \
    -mod=readonly \
    -trimpath \
    -ldflags "-s -w -X github.com/mrofisr/skopos/internal/version.Version=${VERSION}" \
    -o /out/skopos ./cmd/skopos

FROM scratch

COPY --from=build /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
COPY --from=build /out/skopos /skopos

USER 65532:65532
EXPOSE 8080 4319
ENTRYPOINT ["/skopos"]
