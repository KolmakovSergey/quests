package main

import (
	"context"
	"errors"
	"fmt"
	"log"
	"os"
	"os/signal"
	"syscall"

	server "github.com/KolmakovSergey/quest"
)

var ErrServerClosed = errors.New("http: Server closed")

func main() {

	server, err := server.NewServer("8000")

	if err != nil {
		log.Fatalf("error occured while initializing http server: %s", err.Error())
		return
	}

	ctx, cancel := context.WithCancel(context.Background())

	if err = server.Run(); err != ErrServerClosed {
		log.Fatalf("error occured while running http server: %s", err.Error())
		return
	}

	sigchan := make(chan os.Signal, 1)
	signal.Notify(sigchan, syscall.SIGTERM, syscall.SIGINT)

	cancel()

	for s := range sigchan {
		fmt.Println("catch signal:", s)
		if err := server.Stop(ctx); err != nil {
			return
		}
	}

}
