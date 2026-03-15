# Managing Private Keys

1. Create an encrypted keystore from a private key:

```bash
cast wallet import myDeployerKey --interactive
```

It will prompt you for the private key and then a password to encrypt it. The keystore file gets saved to ~/.foundry/keystores/myDeployerKey.

2. Deploy using the keystore:

```bash
forge script script/DeploySimpleStorage.s.sol:DeploySimpleStorage \
  --rpc-url http://127.0.0.1:8545 \
  --keystore ~/.foundry/keystores/myDeployerKey \
  --password "yourpassword" \
  --broadcast
```

Or if you don't want the password in the command, use --password-file pointing to a file containing just the password, or omit it entirely and Foundry will prompt you interactively.

3. Verify it was stored:

```bash
cast wallet list
```

This shows all named keystores you've imported.

A few notes:
The `--account` flag is a shorthand that looks up the keystore by name so you don't need the full path:

```bash
forge script script/DeploySimpleStorage.s.sol:DeploySimpleStorage \
  --rpc-url http://127.0.0.1:8545 \
  --account myDeployerKey \
  --broadcast
```

This is the recommended approach over passing raw private keys via `--private-key` or environment variables, since the key is encrypted at rest and you only need the password at deploy time.