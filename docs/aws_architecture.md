```mermaid
---
title: emu環境
---
graph LR
%% stakeholders
    User
    Externals
%% cdn
    CloudFront
    WAF
    VPCOrigin
%% app
    ALB
    ECS[ECS Service]
%% database
    RDS
%% network
    NATGW[NAT Gateway]
    VPCES3[S3 Gateway Endpoint]
%% VPC and Subnets as subgraph
    subgraph AWS[dev-emu]
        CloudFront
        WAF
        S3
        subgraph VPC[dev-emu-vpc]
            VPCOrigin
            VPCES3
            subgraph PublicSubnet[dev-public-1a/c]
                NATGW
            end
            subgraph PrivateSubnetApp[dev-private-app-1a/c]
                ALB
                ECS
            end
            subgraph PrivateSubnetDB[dev-private-db-1a/c]
                RDS
            end
         end
     end
%% Connections 
    User --> CloudFront --> VPCOrigin --> ALB --> ECS
    CloudFront --- WAF
    ECS --> NATGW ---> Externals
    ECS --> VPCES3 --> S3
    ECS --> RDS
```

## Stack間の依存関係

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