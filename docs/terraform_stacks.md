# Stack間の依存関係

```mermaid
graph TD
    network --> compute --> cdn
    compute --> database
    network --> database
```

## terraform管理外のリソース

- 以下はterraformでresourceを作成せず、参照する場合はdata sourceを使用する
- tfstate配置用のS3バケット
- Route53 hosted zone
- Secrets Manager および Parameter Store
