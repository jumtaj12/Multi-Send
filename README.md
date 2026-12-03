# CodeAlpha – Simple Storage Smart Contract

## Task
A simple Solidity contract that stores an integer, increments it, decrements it, and exposes the value publicly.

## Contract
`contracts/SimpleStorage.sol`

- `storedValue`: public `uint256` state variable; Solidity automatically creates a read getter.
- `increment()`: adds 1.
- `decrement()`: subtracts 1 and safely rejects attempts to go below zero.
- `ValueChanged`: event emitted after each successful update.

## Compile, deploy and test in Remix
1. Open https://remix.ethereum.org.
2. Create `SimpleStorage.sol` and paste the contract source.
3. In **Solidity Compiler**, select compiler `0.8.20` or a compatible `0.8.x` version and compile.
4. In **Deploy & Run Transactions**, choose **Remix VM** and click **Deploy**.
5. Expand the deployed contract:
   - Call `storedValue()`; initial result should be `0`.
   - Call `increment()` twice; `storedValue()` should return `2`.
   - Call `decrement()` once; it should return `1`.
   - Call `decrement()` again; it should return `0`.
   - Call `decrement()` once more; the transaction should revert with `Value is already zero`.

## Suggested evidence
Capture the compiled contract, successful increment/decrement transactions, and the public getter showing the final value.

## Repository name
`CodeAlpha_SimpleStorage`
