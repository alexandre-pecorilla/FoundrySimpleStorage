# Install foundry-zksync

```bash
curl -L https://raw.githubusercontent.com/matter-labs/foundry-zksync/main/install-foundry-zksync | bash
```

It overwrites `forge` and `cast` and adds `anvil-zksync`.
To verify the installation type:

```bash
forge --version
cast --version
anvil-zksync --version
```

# Switch between the two

* `foundryup-zksync` → switches to the zkSync fork
* `foundryup` → switches back to vanilla Foundry

