# aws-emulator-study

## 使い方

```bash
# aws-emulator を起動する
AWS_EMULATOR_UID="$(id -u)" AWS_EMULATOR_GID="$(id -g)" docker compose up -d
# Emulator の証明書・認証情報は .aws/emulator に保存される
# 環境変数を読み込み、tfstate用のバケットを作成する
direnv allow
# terraform apply
cd envs/dev/network
terraform init
terraform apply
```
