// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title SimpleStorage
 * @dev A simple storage contract for testing
 */
contract SimpleStorage {
    uint256 private storedValue;

    event ValueChanged(uint256 newValue);

    /**
     * @dev Store a value
     * @param _value The value to store
     */
    function set(uint256 _value) public {
        storedValue = _value;
        emit ValueChanged(_value);
    }

    /**
     * @dev Retrieve the stored value
     * @return The stored value
     */
    function get() public view returns (uint256) {
        return storedValue;
    }
}

