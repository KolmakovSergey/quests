package quests

import (
	"context"
	"fmt"
	"net/http"
	"strconv"
	"time"
)

type Server struct {
	httpServer *http.Server
}

func ValidatePort(port string) error {
	if port == "" {
		return fmt.Errorf("порт не может быть пустым")
	}

	p, err := strconv.ParseUint(port, 10, 16)
	if err != nil {
		return fmt.Errorf("некорректный порт %q: %w", port, err)
	}

	if p == 0 {
		return fmt.Errorf("порт 0 недопустим")
	}

	// Опционально: запретить ведущие нули ("08080") и знак "+"
	if strconv.FormatUint(p, 10) != port {
		return fmt.Errorf("порт должен быть записан без лишних символов: %q", port)
	}

	return nil
}

func NewServer(port string) (*Server, error) {
	err := ValidatePort(port)
	if err != nil {
		return nil, err
	} else {
		return &Server{
			httpServer: &http.Server{
				Addr:           ":" + port,
				MaxHeaderBytes: 1 << 20, // это побитовый сдвиг единицы влево на 20 позиций, что равно 2^20 = 1 048 576 байт (ровно 1 мегабайт).
				ReadTimeout:    time.Second * 10,
				WriteTimeout:   time.Second * 10,
			},
		}, nil
	}

}

func (s *Server) Run() error {
	return s.httpServer.ListenAndServe()
}

func (s *Server) Stop(ctx context.Context) error {
	return s.httpServer.Shutdown(ctx)
}
