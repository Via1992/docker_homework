FROM golang:1.25

WORKDIR /app

COPY . .

RUN go mod tidy 

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /first_app

CMD ["/first_app"]