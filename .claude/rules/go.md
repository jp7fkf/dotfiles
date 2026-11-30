---
paths: ["**/*.go", "**/go.mod"]
---
# Go
- 変更後は `gofmt` と `go vet ./...` を通す
- エラーは握りつぶさず `fmt.Errorf("...: %w", err)` でラップする
- テストはテーブル駆動を優先し、`t.Run` でサブテスト化する
- `context.Context` は第一引数で受け渡し、構造体に保持しない
- goroutine を起動する場合は終了条件(ctx / WaitGroup / errgroup)を明示する
- 依存追加は理由を説明してから行う。`go mod tidy` の差分も確認する
