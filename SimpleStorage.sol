// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title SimpleStorage
/// @notice Stores an unsigned integer and allows anyone to increment or decrement it.
contract SimpleStorage {
    uint256 public storedValue;

    event ValueChanged(uint256 newValue, address indexed changedBy);

    /// @notice Increase the stored value by one.
    function increment() external {
        storedValue += 1;
        emit ValueChanged(storedValue, msg.sender);
    }

    /// @notice Decrease the stored value by one.
    /// @dev Reverts instead of underflowing when the value is already zero.
    function decrement() external {
        require(storedValue > 0, "Value is already zero");
        storedValue -= 1;
        emit ValueChanged(storedValue, msg.sender);
    }
}
