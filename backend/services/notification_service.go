package services

import (
	"fmt"
	"time"
)

func SendWelcomeNotification(username string) {
	time.Sleep(1 * time.Second)
	fmt.Println("Welcome notification sent to", username)
}