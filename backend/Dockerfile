# Build the Go API server.
FROM golang:1.27-alpine AS build
WORKDIR /src

# Download dependencies first so they are cached between builds.
COPY go.mod go.sum* ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/financesite ./cmd/financesite

# Small runtime image with only the binary.
FROM alpine:3.22
RUN apk add --no-cache ca-certificates tzdata \
    && adduser -D -H app
WORKDIR /app
COPY --from=build /out/financesite /app/financesite
USER app
ENV LISTEN_ADDR=:8080
EXPOSE 8080
ENTRYPOINT ["/app/financesite"]
