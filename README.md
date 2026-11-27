# Orle Swap

Swap contracts, routing SDK, token locks and private balances for Orle Agent. The router supports wallet and vault escrow orders through Uniswap. The stake contract provides fee discounts. The private pool and verifier check proofs for withdrawals and swaps.

[Website](https://orleagent.xyz) · [Documentation](https://orleagent.xyz/docs/)

[Orle Core](https://github.com/orleagent/orle-core) integrates the Swap SDK into its MCP tools. [Orle Pad](https://github.com/orleagent/orle-pad) provides the job marketplace.

## Robinhood Chain mainnet

The router, spend verifier and private pool are deployed on chain ID 4663. The deployment record lists their addresses, creation transactions, block numbers and runtime bytecode hashes. [Swap mainnet deployment](docs/deployments/robinhood-mainnet.json)

The router was deployed with staking and buybacks disabled. In this configuration, it charges a 20-basis-point fee and sends the full fee to the Orle treasury.

## Build from source

```sh
git clone --recurse-submodules https://github.com/orleagent/orle-swap.git
cd orle-swap
forge build
forge test --match-contract TokenLockTest
npm --prefix sdk ci
npm --prefix sdk run typecheck
```

The [privacy workspace](privacy/) contains the Rust prover and Solidity verifier. The WebAssembly prover build lives at `privacy/wasm/build.sh`.

## Deployment configuration

The deployment script takes an explicit `ORLE_SWAP_CONFIG` JSON file with `chainId`, `stakeToken`, `settlementToken`, `wrappedNative`, `universalRouter`, `treasury`, `curve`, and `poolHook`. The RPC and signer are supplied as operator-local files. The script checks that the RPC chain matches the configuration and binds resumable deployment progress to the configured dependencies and deployer.

Historical fork tests exercise the reference deployment on a simulated chain.

## Source and license

Adapted from [the MIT-licensed swap and privacy protocol at commit `6d5a05c`](https://github.com/ostraagent/ostra-swap/tree/6d5a05c8c97c88905ab4e1013eadb14e7d8f8919). See [LICENSE](LICENSE) and dependency license notices.
