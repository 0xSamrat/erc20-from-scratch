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


   /**
    * @dev testing happy path of a transaction. 
    * It tests the transfer function working correctly or not
    */
   function test_transfer_moveBalance() public {
    uint256 amount = 100;
    token.transfer(alice,amount);

    assertEq(token.balanceOf(alice), amount);

    assertEq(
        token.balanceOf(address(this)),
         (token.totalSupply() - amount));

   }

   /**
    * @dev Testing ERC20's transfer revert when send token to zero address
    */

   function test_transferToZeroRevert() public {
    vm.expectRevert();
    token.transfer(address(0), 10);
   }


   function test_approve_checkAllowance() public {
    uint256 amount = 100;

    token.approve(bob, amount);

    assertEq(token.allowance(address(this), bob), amount);
   }


/**
 * @dev Checks vm.prank simulates real user
 * approve working or not
 * allowence is reducing after transfer
 */


   function test_allowance_afterTransferFrom() public {
    token.transfer(alice, 800);

    vm.prank(alice);
    token.approve(address(this), 700);

    token.transferFrom(alice, bob, 600);

    uint256 remainingAllowance = token.allowance(alice, address(this));

    assertEq(remainingAllowance, 100);
   }
}

