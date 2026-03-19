# Deploy contracts on ZKsync Sepolia Testnet

## Deploy from script

```bash
forge script script/DeploySimpleStorage.s.sol:DeploySimpleStorage \
  --rpc-url https://sepolia.era.zksync.dev \
  --account $ACCOUNT \
  --broadcast \
  --zksync \
  --legacy
```


## Verify the contract

```bash
forge verify-contract \
  $CONTRACT_ADDRESS \
  src/SimpleStorage.sol:SimpleStorage \
  --zksync \
  --verifier zksync \
  --verifier-url https://explorer.sepolia.era.zksync.dev/contract_verification
```