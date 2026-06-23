package middleware

import (
	"backend/services"
	"net/http"
	"strings"

	"github.com/gin-gonic/gin"
)

func RequireJwt(c *gin.Context) {
	authheader := c.GetHeader("Authorization")
	if !strings.HasPrefix(authheader, "Bearer ") {
		c.JSON(http.StatusUnauthorized, gin.H{"message": "missing token!"})
		c.Abort()
		return
	}
	claims, err := services.VerifyToken(strings.TrimPrefix(authheader, "Bearer "))
	if err != nil {
		c.JSON(http.StatusUnauthorized, gin.H{"error": "invalid token"})
		c.Abort()
		return
	}
	c.Set("user_id", int(claims["user_id"].(float64)))
	c.Next()
}