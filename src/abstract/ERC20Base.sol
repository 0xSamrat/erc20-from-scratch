// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {IERC20} from "../interface/IERC20.sol";
import {Context} from "./Context.sol";

 error ERC20InsufficientBalance(address from, uint256 requested, uint256 available);
 error InvalidSender(address sender);
 error InvalidReciver(address receiver);

 event Transfer(address indexed from, address indexed to, uint256 amount);
 event Approval(address indexed owner, address indexed spendder, uint256 amount);

abstract contract ERC20Base is IERC20, Context {

    mapping(address => uint256) private _balances;
    mapping (address => mapping(address => uint256)) private _allowances;

    uint256 private _totalSupply;

    string private _name;
    string private _symbol;

    constructor(string memory name_, string memory symbol_) {
        _name = name_;
        _symbol = symbol_;
    }

    function name() external view virtual returns(string memory) {
        return _name;
    }

    function symbol() external view virtual returns(string memory) {
        return _symbol;
    }

    function decimal() external pure virtual returns(uint256) {
        return 1e18;
    }

    function totalSupply() external view virtual returns(uint256) {
        return _totalSupply;
    }

    function balanceOf(address owner) external view virtual returns(uint256) {
        return _balances[owner];
    }

    function transfer(address to, uint256 amount) external virtual returns(bool) {
        address from = _msgSender();
        _transfer(from, to, amount);
        return true;


    }

    function _transfer(address from, address to, uint256 amount) internal virtual {
        if (from == address(0)) {
            revert InvalidSender(from);
        } 

        if (to == address(0)) {
            revert InvalidReciver(to);
        }
        _update(from, to, amount);

        emit Transfer(from, to, amount);


    }


    function _update(address from, address to, uint256 amount) internal virtual {
        if (from == address(0)) {
            // This will check overflow. Underflow check is not needed because we are using uint
            _totalSupply += amount;
        } else {
            uint256 fromBalance = _balances[from];
            if (fromBalance < amount ){
                revert ERC20InsufficientBalance(from, fromBalance, amount);
            }
            unchecked { // we don't need to check because amount < banace[from] < totalSupply
            _balances[from] -= amount;
            }

        }

        if (to == address(0)) {
            unchecked {
                _totalSupply -= amount;
            } 
        } else {
            unchecked {
                _balances[to] += amount;
            }
            }

            emit Transfer(from, to, amount);
    }



    
}