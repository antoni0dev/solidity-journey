// SPDX-License-Identifier: MIT
pragma solidity ^0.8.35;

contract SimpleStorage {
    uint256 private favouriteNumber;

    event NumberChanged(uint256 newNumber);

    function store(uint256 _number) public {
        favouriteNumber = _number;
        emit NumberChanged(_number);
    }

    function retrieve() public view returns (uint256) {
        return favouriteNumber;
    }
}
