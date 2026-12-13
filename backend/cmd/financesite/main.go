package main

import (
	"fmt"
	"net/http"
	"os"
	"financesite/main/api/handler"
)

func main() {
	mux := http.NewServeMux()
	fs := http.FileServer(http.Dir("./ui/dist"))
    
    mux.Handle("/", fs)

	mux.HandleFunc("GET /api/expenses", handler.GetExpenses)
	mux.HandleFunc("POST /api/uploadExpenses", handler.UploadExpenseFile)
	mux.HandleFunc("PUT /api/expenses", handler.Put)
	mux.HandleFunc("DELETE /api/expenses", handler.Del)

	// LISTEN_ADDR lets Docker listen on all interfaces (":8080");
	// running locally keeps the old localhost-only default.
	addr := os.Getenv("LISTEN_ADDR")
	if addr == "" {
		addr = "localhost:8080"
	}
	fmt.Println("Listening on " + addr + "...")

    err := http.ListenAndServe(addr, mux)
    if err != nil {
        fmt.Println(err)
    }
}
