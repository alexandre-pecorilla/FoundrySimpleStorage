# Find compiler version

Find the version of the compiler that was used to compile SimpleStorage.sol

```bash
cat out/SimpleStorage.sol/SimpleStorage.json | jq -r '.rawMetadata | fromjson | .compiler'
```

Add this to foundry.toml (under `[profile.default]`) to select the version of the compiler you want forge to use project-wide:

```toml
solc_version = "0.8.34"
```