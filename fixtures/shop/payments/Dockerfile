FROM golang:1.24 AS build
WORKDIR /src
COPY . .
RUN go build -o /payments ./cmd/payments
FROM gcr.io/distroless/base
COPY --from=build /payments /payments
CMD ["/payments"]
