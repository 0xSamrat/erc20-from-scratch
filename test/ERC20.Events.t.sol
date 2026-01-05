// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "forge-std/Vm.sol";
import "../src/example/TestToken.sol";

contract ERC20EventsTest is Test {
    TestToken token;

    address alice = address(0xA11CE);
    address bob   = address(0xB0B);

    function setUp() public {
        token = new TestToken();
    }

    function test_transfer_emitSignal() public {
        vm.recordLogs();

        token.transfer(alice, 100);
         token.transfer(alice, 100);
      Vm.Log[] memory logs = vm.getRecordedLogs();

        uint256 count;

        for (uint i=0; i< logs.length; i++) {
            if (logs[i].topics[0] == keccak256("Transfer(address,address,uint256)")){
                count++;
            }
        }

        assertEq(count,2, "Assert emmited more than one");

    }
}

