# aws-emulator-study

## 使い方

```bash
# aws-emulator を起動する
docker compose up -d
# 環境変数を読み込み、tfstate用のバケットを作成する
direnv allow
# terraform apply
cd envs/dev/network
terraform init
terraform apply
```
