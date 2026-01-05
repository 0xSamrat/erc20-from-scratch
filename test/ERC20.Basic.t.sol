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

    // function test_transfer_emitSignal() public {
    //     vm.recordLogs();

    //     vm.Log[] memory log = vm.getRecordedLogs();

        
    // }
}

