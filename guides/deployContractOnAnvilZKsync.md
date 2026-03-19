# Deploy a contract on a local ZKsync node (anvil-zksync)

## Deploy manually

Run `anvil-zksync`

Deploy with `forge create`

```bash
forge create src/SimpleStorage.sol:SimpleStorage \
  --rpc-url http://localhost:8011 \
  --private-key $PRIVATE_KEY \
  --zksync \
  --legacy \
  --broadcast
```

## Deploy with a script

```bash
forge script script/DeploySimpleStorage.s.sol:DeploySimpleStorage \
  --rpc-url http://127.0.0.1:8011 \
  --account myDeployerKey \
  --broadcast \
  --zksync \
  --legacy
```