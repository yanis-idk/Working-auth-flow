package services

import (
	"bytes"
	"crypto/rand"
	"encoding/base64"
	"strings"

	"golang.org/x/crypto/argon2"
)

func HashPassword(password string) string {
	salt := make([]byte, 16)
	rand.Read(salt)
	hash:=argon2.IDKey([]byte(password),salt,1,64*1024,4,32)
	return base64.RawStdEncoding.EncodeToString(salt)+"$"+base64.RawStdEncoding.EncodeToString(hash)

}

func VerifyPassword(password,encoded string) bool{

	parts:=strings.Split(encoded, "$")
	salt,_:=base64.RawStdEncoding.DecodeString(parts[0])
	oldhash,_:=base64.RawStdEncoding.DecodeString(parts[1])
	newhash:=argon2.IDKey([]byte(password),salt,1,64*1024,4,32)


	return bytes.Equal(newhash,oldhash)
}