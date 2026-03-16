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

4. Compile contracts with a specific compiler version

```bash
forge build --use 0.8.34
```

Add the `--force` flag if the code hasn't changed but you want to use a newer compiler version.

Add this to foundry.toml (under `[profile.default]`) to select the version of the compiler you want forge to use project-wide:

```toml
solc_version = "0.8.34"
```