# Solidity Test Project

这是一个用于测试的 Solidity 项目，使用 Hardhat 作为开发框架。

## 项目结构

```
solidy-test/
├── contracts/          # Solidity 合约文件
│   └── SimpleStorage.sol
├── scripts/            # 部署脚本
│   └── deploy.js
├── test/               # 测试文件
│   └── SimpleStorage.test.js
├── hardhat.config.js   # Hardhat 配置文件
└── package.json        # 项目依赖
```

## 安装依赖

```bash
npm install
```

## 编译合约

```bash
npm run compile
```

## 运行测试

```bash
npm run test
```

## 启动本地节点

```bash
npm run node
```

## 部署合约

```bash
npm run deploy
```

## 合约说明

### SimpleStorage

一个简单的存储合约，用于测试：
- `set(uint256 _value)`: 设置存储的值
- `get()`: 获取存储的值

## 开发工具

- **Hardhat**: 开发框架
- **Solidity**: 0.8.20
- **ethers.js**: 以太坊库

