FROM golang:1.24.0-alpine

WORKDIR /app

COPY go.mod  ./
RUN go mod tidy

COPY . .
RUN go build -o main .

CMD ["./main"]