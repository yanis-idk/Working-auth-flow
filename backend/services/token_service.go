package services

import (
	"fmt"
	"time"
	"github.com/golang-jwt/jwt/v5"
)

var secretKey = []byte("yanis") 

func GenerateToken(userID int) (string, error) {
	claims := jwt.MapClaims{
		"user_id": userID,
		"exp":     time.Now().Add(24 * time.Hour).Unix(),
	}
	token := jwt.NewWithClaims(jwt.SigningMethodHS256, claims)
	return token.SignedString(secretKey)
}

func VerifyToken(tokenstr string ) (jwt.MapClaims,error) {
token,err:=jwt.Parse(tokenstr,func(t *jwt.Token) (interface{}, error) {
	return secretKey,nil
})
if err!=nil{
	return nil,err
}
claims,ok:=token.Claims.(jwt.MapClaims)
if !ok || !token.Valid{
	return nil,fmt.Errorf("invalid token!")
}
return claims,nil



}
