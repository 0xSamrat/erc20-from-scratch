// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.0;

import {ERC20Base} from "../abstract/ERC20Base.sol";
import {IERC20} from "../interface/IERC20.sol";

contract TestToken is ERC20Base {
    constructor() ERC20Base("Test Token", "TKN") {
        _mint(msg.sender, 1e18);
    }

    
}