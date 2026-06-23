package database

import (
	"backend/models"
	"context"
	"fmt"

	"github.com/jackc/pgx/v5"
)


func CreateUser(username, passwordHash string) (int, error) {
	var id int
	err := Pool.QueryRow(
		context.Background(),
		"INSERT INTO users (username, password_hash) VALUES ($1, $2) RETURNING id",
		username, passwordHash,
	).Scan(&id)
	return id, err
}
func GetUserById(id int) (models.User, error) {
	var u models.User
	err := Pool.QueryRow(
		context.Background(),
		`SELECT id, username, password_hash FROM users WHERE id=$1`,
		id,
	).Scan(&u.ID, &u.Username, &u.PasswordHash)

	if err == pgx.ErrNoRows {
		return models.User{}, fmt.Errorf("user not found")
	}
	return u, err
}

func GetUserByUsername(username string) (models.User, error) {
	var u models.User
	err := Pool.QueryRow(
		context.Background(),
		`SELECT id, username, password_hash FROM users WHERE username=$1`,
		username,
	).Scan(&u.ID, &u.Username, &u.PasswordHash)

	if err == pgx.ErrNoRows {
		return models.User{}, fmt.Errorf("user not found")
	}
	return u, err
}