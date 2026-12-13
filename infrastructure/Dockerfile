# Runs the goose migrations in db_schema/ against Postgres, then exits.
FROM golang:1.27-alpine AS build
ARG GOOSE_VERSION=v3.30.2
# Leave out drivers for databases we don't use to keep the binary small.
RUN CGO_ENABLED=0 go install \
    -tags='no_clickhouse no_libsql no_mssql no_mysql no_sqlite3 no_vertica no_ydb' \
    github.com/pressly/goose/v3/cmd/goose@${GOOSE_VERSION}

FROM alpine:3.22
COPY --from=build /go/bin/goose /usr/local/bin/goose
COPY db_schema /migrations
ENV GOOSE_DRIVER=postgres \
    GOOSE_MIGRATION_DIR=/migrations
# GOOSE_DBSTRING (the Postgres connection string) is supplied at run time.
ENTRYPOINT ["goose"]
CMD ["up"]
