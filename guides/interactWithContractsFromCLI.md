# Interact with contracts from the CLI

Works the same for L1 and ZKsync

1. Send a transaction

Here we're calling the store function from SimpleStorage and passing 777 as argument.

```bash
cast send $CONTRACT_ADDRESS "store(uint256)" 777 --account $ACCOUNT --rpc-url $RPC_URL
```

2. Read data on the blockchain

Here we're calling the retrieve function from SimpleStorage (it's a view function).

```bash
cast call $CONTRACT_ADDRESS "retrieve()" --account $ACCOUNT --rpc-url $RPC_URL
```

Result will be in hex. To convert to decimal:

```bash
cast to-dec $(cast call $CONTRACT_ADDRESS "retrieve()" --account $ACCOUNT --rpc-url $RPC_URL)
```

