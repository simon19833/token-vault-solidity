# Token Vault (Solidity)

An ownable + pausable ERC20 token vault.
Users deposit tokens (requires approve), and only the owner can withdraw.
Tested on Sepolia using Remix + MetaMask.

## Features
- ERC20 deposits via `transferFrom`
- Owner-only withdrawals
- Emergency pause / unpause
- Events for deposit / withdraw / pause

## On-chain proof
See `PROGRESS_LOG.md`.
