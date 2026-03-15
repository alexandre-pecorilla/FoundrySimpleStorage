# Compile contracts

1. Compile all contracts of the forge project

```bash
forge build
```

2. Compile contracts with regex pattern

Specific contract:

```bash
forge build --match-contract SimpleStorage
```

Pattern matching:

```bash
forge build --match-contract "^Simple"
```

Note: `--match-contract` has a short form: `-mc`

3. Compile contracts with file path

```bash
forge build --contracts src/SimpleStorage.sol
```

