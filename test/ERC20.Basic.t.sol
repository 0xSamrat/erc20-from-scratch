// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import "../src/example/TestToken.sol";

contract ERC20BasicTest is Test {
    TestToken token;

    address alice = address(0xA11CE);
    address bob   = address(0xB0B);

    function setUp() public {
        token = new TestToken();
    }

    /** 
     * @dev check mint happend
     * catches constructor bugs early
     */

   function test_initialSupplyAssignDeveloper() public {
    uint256 supply = token.totalSupply();
    uint256 balance = token.balanceOf(address(this));

    assertEq(supply, balance);
   }
}

