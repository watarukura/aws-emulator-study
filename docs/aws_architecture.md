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
    RDS[RDS Aurora\nPostgreSQL]
    ElastiCache[ElastiCache\nValkey]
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
                ElastiCache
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
