package quests

import "time"

type User struct {
	Id            uint64    `json:"-"`
	Login         string    `json:"login"`
	Password      string    `json:"password"`
	Phone         string    `json:"phone"`
	Email         string    `json:"email"`
	RegistratedAt time.Time `json:"registrated_at"`
}
