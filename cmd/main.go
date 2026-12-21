package main

import (
	"log"

	server "github.com/KolmakovSergey/quest"
)

func main() {

	server, err := server.NewServer("8000")
	if err != nil {
		log.Fatalf("error occured while running http server: %s", err.Error())
		return
	}

	if err = server.Run(); err != nil {
		log.Fatalf("error occured while running http server: %s", err.Error())
		return
	}

}
