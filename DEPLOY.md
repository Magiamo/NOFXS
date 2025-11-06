# AI交易系统部署指南

## 系统要求

- Docker
- Docker Compose

## 快速开始

### 1. 配置环境变量

复制环境变量模板：
```bash
cp .env.example .env
```

编辑 `.env` 文件，修改端口配置（可选）：
```
BACKEND_PORT=8080
FRONTEND_PORT=3000
TIMEZONE=Asia/Shanghai
```

### 2. 启动服务

使用 Docker Compose 启动所有服务：
```bash
docker-compose up -d --build
```

### 3. 访问系统

- 前端界面: http://localhost:3000
- 后端API: http://localhost:8080

### 4. 管理员模式

系统默认启用管理员模式，无需登录即可访问。

访问前端后会自动跳转到配置页面 (AI Traders)，您可以在此：
- 创建和配置AI交易员
- 设置交易参数
- 监控交易状态

### 5. 停止服务

```bash
docker-compose down
```

## 配置说明

### 系统配置

编辑 `config.json` 文件配置系统参数：

```json
{
  "admin_mode": true,
  "api_server_port": 8080,
  "max_daily_loss": 100.0,
  "max_drawdown": 200.0,
  "leverage": {
    "btc_eth_leverage": 5,
    "altcoin_leverage": 5
  }
}
```

### 数据持久化

系统数据存储在以下位置：
- `config.db` - 配置数据库
- `decision_logs/` - AI决策日志
- `prompts/` - AI提示词模板

## 故障排查

### 查看日志

```bash
# 查看所有服务日志
docker-compose logs -f

# 查看后端日志
docker-compose logs -f trading-backend

# 查看前端日志
docker-compose logs -f trading-frontend
```

### 重新构建

如果修改了配置或代码，需要重新构建：
```bash
docker-compose up -d --build --force-recreate
```

## 注意事项

⚠️ **风险提示**: 
- AI自动交易有风险，建议小额资金测试
- 请勿在生产环境使用默认配置
- 定期备份配置数据库

## 技术支持

如遇问题，请检查：
1. Docker服务是否正常运行
2. 端口是否被占用
3. 配置文件格式是否正确
