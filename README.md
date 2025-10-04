# Base Token Deploy (Foundry)

Bu repo, Base ağında basit bir ERC-20 token kontratı geliştirmek, test etmek ve deploy etmek için minimum bir setup sağlar. Rehber Base dokümantasyonundan esinlenmiştir (bkz. https://docs.base.org/get-started/launch-token).

Kaynak: https://docs.base.org/get-started/launch-token

## Kurulum
1) Foundry kur
- curl -L https://foundry.paradigm.xyz | bash
- foundryup

2) Bağımlılıklar
- forge install OpenZeppelin/openzeppelin-contracts

3) .env oluştur
- cp .env.example .env
- PRIVATE_KEY, BASESCAN_API_KEY değerlerini gir

## Test çalıştırma
forge test -vv

## Deploy (Base Sepolia)
source .env
forge script script/DeployToken.s.sol:DeployToken --rpc-url base_sepolia --broadcast --verify

## Deploy (Base Mainnet)
source .env
forge script script/DeployToken.s.sol:DeployToken --rpc-url base_mainnet --broadcast --verify
