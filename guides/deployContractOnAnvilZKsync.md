# Deploy a contract on a local ZKsync node (anvil-zksync)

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