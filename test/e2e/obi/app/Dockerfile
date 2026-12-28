# syntax=docker/dockerfile:1

FROM golang:1.27.5@sha256:3e9fdd830830e9c6005d172aefd8a14aa1fd193c9975c6cb244b7810173f6d1a AS build
WORKDIR /src
COPY go.mod main.go ./
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags "-s -w" -o /out/e2e-server .

FROM scratch
COPY --from=build /out/e2e-server /app/e2e-server
EXPOSE 8080
ENTRYPOINT ["/app/e2e-server"]
