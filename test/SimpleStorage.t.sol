// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {SimpleStorage} from "../src/SimpleStorage.sol";

contract SimpleStorageTest is Test {
    SimpleStorage simpleStorage;

    function setUp() public {
        simpleStorage = new SimpleStorage();
    }

    function test_InitialValueIsZero() public view {
        assertEq(simpleStorage.retrieve(), 0);
    }

    function test_StoreUpdatesValue() public {
        simpleStorage.store(42);
        assertEq(simpleStorage.retrieve(), 42);
    }
}
