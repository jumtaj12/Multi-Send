// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title MultiSend
/// @author Jumanah Tajudeen
/// @notice Allows users to send ETH to multiple wallet addresses in one transaction.
contract MultiSend {
    event PaymentSent(address indexed recipient, uint256 amount);

    /// @notice Sends ETH to multiple recipients.
    /// @param recipients Array of payable wallet addresses.
    /// @param amounts Array of amounts in wei, matching recipients by index.
    function multiSend(
        address payable[] calldata recipients,
        uint256[] calldata amounts
    ) external payable {
        require(recipients.length == amounts.length, "Array length mismatch");

        uint256 totalAmount = 0;

        for (uint256 i = 0; i < amounts.length; i++) {
            require(recipients[i] != address(0), "Invalid recipient");
            totalAmount += amounts[i];
        }

        require(msg.value == totalAmount, "Incorrect ETH amount");

        for (uint256 i = 0; i < recipients.length; i++) {
            (bool success, ) = recipients[i].call{value: amounts[i]}("");
            require(success, "Transfer failed");

            emit PaymentSent(recipients[i], amounts[i]);
        }
    }
}
