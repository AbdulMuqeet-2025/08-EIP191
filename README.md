# Assignment 08 - EIP-191

## Overview

EIP-191 defines a standard format for prefixed signed messages in Ethereum. It helps prevent ordinary transaction data from being confused with signed messages by first adding a recognizable prefix and length before hashing.

This assignment demonstrates Ethereum signed message hashing. A message is hashed with Keccak-256, wrapped in the EIP-191 signed-message format, and hashed again so it can be signed or recovered by an Ethereum wallet.

## Features

- Keccak-256 message hashing
- Ethereum signed message hash generation
- Signer address recovery using `ecrecover`
- Signature validation, including `v` and `s` values
- Invalid signature rejection

## Testing

All 6 Foundry tests passed.

```shell
forge test -vv
forge test --gas-report
```

## Local Deployment

- **Network:** Anvil
- **Chain ID:** `31337`
- **Contract address:** `0x8ce361602B935680E8DeC218b820ff5056BeB7af`

## Tools Used

- Solidity
- Foundry
- Forge
- Cast
- Anvil
