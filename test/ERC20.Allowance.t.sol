// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import "../src/example/TestToken.sol";

contract ERC20AllowanceTest is Test {
    TestToken token;

    address alice = address(0xA11CE);
    address bob   = address(0xB0B);

    function setUp() public {
        token = new TestToken();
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


/**
 * @dev Prevents unauthorized spending
 */
   function test_tranceferFrom_insufficiantAmount() public {
     token.transfer(alice, 800);

    vm.prank(alice);
    token.approve(address(this), 700);

    vm.expectRevert();
    token.transferFrom(alice, bob, 800);
   }
}

