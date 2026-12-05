CodeAlpha Task 2 - MultiSend Smart Contract
Project Overview
MultiSend is an Ethereum smart contract written in Solidity. It allows a user to send ETH to multiple wallet addresses in a single transaction.

The user supplies a list of recipient addresses and a matching list of amounts. The contract checks the inputs and transfers the specified amounts.
Technologies Used
- Solidity ^0.8.20
- Ethereum-compatible blockchain
- Remix IDE for compilation and testing
Features
- Sends ETH to multiple recipients in one transaction.
- Checks that the recipient and amount arrays have the same length.
- Rejects the zero address.
- Checks that the ETH attached to the transaction equals the sum of the requested payments.
- Emits a PaymentSent event for each successful transfer.
- Reverts the transaction if a transfer fails.
Contract Function
multiSend(address payable[] recipients, uint256[] amounts)
- recipients: Wallet addresses that should receive ETH.
- amounts: Amounts to send to each recipient, expressed in wei.
- The amount at each index is sent to the recipient at the same index.
- The caller must attach exactly the sum of all amounts as msg.value.
Example
To send:
Recipient	Amount
Wallet A	0.1 ETH
Wallet B	0.2 ETH
Wallet C	0.3 ETH
Total	0.6 ETH


The amounts array must contain the values in wei:
- 0.1 ETH = 100000000000000000 wei
- 0.2 ETH = 200000000000000000 wei
- 0.3 ETH = 300000000000000000 wei
For this example, attach 0.6 ETH to the transaction and provide the three corresponding recipient addresses.
How to Compile and Test
1. Open Remix IDE.
2. Create a file named MultiSend.sol.
3. Paste the contract code into the file.
4. In the Solidity Compiler tab, select version 0.8.20 or a compatible newer 0.8.x version.
5. Compile the contract.
6. Deploy it in Remix VM for testing.
7. Call multiSend() with recipient addresses and their corresponding amounts in wei.
8. Enter the exact total amount in the Value field and select Ether as the unit if entering an ETH amount.
9. Execute the transaction and check the recipient balances and emitted events.
Use test accounts and test ETH only. Do not test with real funds.
Security and Limitations
- If any transfer fails, require(success, ...) reverts the transaction, including earlier transfers in that same transaction.
- Recipient smart contracts can execute code when they receive ETH because the contract uses low-level call.
- Very large recipient lists may run out of gas.
- This is a learning project, not an audited payment contract. It should not be used to hold or distribute real funds without a professional security review.
Learning Outcomes
This project demonstrates:
- Solidity functions and arrays.
- Payable functions and receiving ETH.
- msg.value and Wei denominations.
- Loops and input validation.
- Low-level ETH transfers using call.
- Events and transaction reversion.
Author
Jumanah Tajudeen

Developed as part of the CodeAlpha Blockchain Development Internship
