package main

import (
	"github.com/gin-gonic/gin"

	"backend/database"
	"backend/handlers"
	"backend/middleware"
)

func main() {
	if err := database.Connect(); err != nil {
		panic(err)
	}

	r := gin.Default()

	r.POST("/register", handlers.Register)
	r.POST("/login", handlers.Login)
	r.GET("/me", middleware.RequireJwt, handlers.Me)

	r.Run(":8081")
}