package database

import (
	"context"

	"github.com/jackc/pgx/v5/pgxpool"
)

var Pool *pgxpool.Pool

func Connect() error{
	var err error
	Pool,err = pgxpool.New(context.Background(),"postgres://postgres:yanis@localhost:5432/rideapp")
	if err!=nil{
		return err

	}
	_,err=Pool.Exec(context.Background(),`CREATE TABLE IF NOT EXISTS users(
	id SERIAL PRIMARY KEY,
	username TEXT UNIQUE NOT NULL,
	password_hash TEXT NOT NULL
	);`)
	return err
}