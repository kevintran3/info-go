FROM golang:1.26-alpine AS build

WORKDIR /app
COPY go.* ./
COPY *.go ./

RUN apk add --no-cache git && go mod download
RUN CGO_ENABLED=0 go build -o /go-info


FROM alpine:3.24

RUN apk upgrade --no-cache

COPY --from=build /go-info /app/go-info
WORKDIR /app

EXPOSE ${PORT:-8080}

CMD ["./go-info"]
