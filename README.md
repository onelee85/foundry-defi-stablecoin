# 去中心化稳定币系统 (Decentralized Stablecoin System)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

这是一个基于Foundry开发的去中心化稳定币系统，类似于DAI，但没有治理和费用，仅由WETH和WBTC作为抵押品支持。

## 📋 项目概述

本项目实现了一个与美元1:1锚定的去中心化稳定币(DSC)，具有以下特点：

- **外部抵押**: 使用WETH和WBTC作为抵押品
- **算法稳定**: 通过智能合约机制维持稳定
- **超额抵押**: 系统始终保持超额抵押状态
- **链下价格预言机**: 使用Chainlink价格预言机获取资产价格

## 🏗️ 系统架构

### 核心组件

1. **DecentralizedStableCoin.sol**: 稳定币合约，实现了ERC20标准和销毁功能
2. **DSCEngine.sol**: 核心引擎，处理抵押品存款、取款、稳定币铸造和赎回
3. **价格预言机**: 使用Chainlink ETH/USD和BTC/USD价格对

### 关键机制

- **健康因子**: 系统使用健康因子来确保抵押品充足，最低健康因子为1
- **清算机制**: 当用户健康因子低于1时，其他用户可以清算其抵押品
- **超额抵押**: 用户需要至少200%的抵押率（50%清算阈值）

## 🚀 快速开始

### 先决条件

- [Foundry](https://getfoundry.sh/)
- [Git](https://git-scm.com/)
### 安装

```bash
# 克隆项目
git clone <repository-url>
cd foundry-defi-stablecoin

# 安装依赖
forge install
```

## 🛡️ 安全特性
- 使用ReentrancyGuard防止重入攻击
- 严格的健康因子检查
- 所有操作都需要非零金额检查
- 只允许预定义的抵押品类型
- 使用Chainlink价格预言机确保价格准确性
## 📚 依赖项
- OpenZeppelin Contracts
- Chainlink Contracts

⚠️ 免责声明
本项目仅供学习和研究目的，不应用于生产环境。智能合约可能存在安全风险，在部署到主网之前应进行充分的审计和测试。
