// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {IERC20} from "../interface/IERC20.sol";
import {Context} from "./Context.sol";

 error ERC20InsufficientBalance(address from, uint256 requested, uint256 available);
 error ERC20InvalidSender(address sender);
 error ERC20InvalidReciver(address receiver);
 error ERC20InvalidApproval(address from, uint requested, uint256 available);

 event Transfer(address indexed from, address indexed to, uint256 amount);
 event Approval(address indexed owner, address indexed spender, uint256 amount);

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

    function name() public view virtual returns(string memory) {
        return _name;
    }

    function symbol() public view virtual returns(string memory) {
        return _symbol;
    }

    function decimal() public pure virtual returns(uint256) {
        return 1e18;
    }

    function totalSupply() public view virtual returns(uint256) {
        return _totalSupply;
    }

    function balanceOf(address owner) public view virtual returns(uint256) {
        return _balances[owner];
    }

    function transfer(address to, uint256 amount) public virtual returns(bool) {
        address from = _msgSender();
        _transfer(from, to, amount);
        return true;
    }

    function approve(address spender, uint amount) public virtual returns(bool) {
        address owner = _msgSender();
        _approve(owner, spender, amount);
        return true;
    }
/**
 *  @dev TransferFrom means from is some who give me the permission to move his/her money on the behalf of them. 
 *  _spentAllowance checks does the spender(msg.owner) has the authoroity to pay in the behalf of owner.

*/
    function transferFrom(address from, address to, uint256 amount) public virtual returns(bool) { 
        address spender = _msgSender();
        _spentAllowance(from, spender, amount);
        _transfer(from, to, amount);
        return true;

    }

    function allowence(address owner, address spender) public view virtual returns(uint256) {
      return _allowence(owner, spender);
    }

    function _transfer(address from, address to, uint256 amount) internal virtual {
        if (from == address(0)) {
            revert ERC20InvalidSender(from);
        } 

        if (to == address(0)) {
            revert ERC20InvalidReciver(to);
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

    function _approve(address owner, address spender, uint256 amount) internal {
        _approve(owner, spender, amount, true);
    }

    function _mint(address to, uint amount) internal virtual returns(bool) {
        if (to == address(0)) {
            revert ERC20InvalidReciver(to);
        }
        
        _update(address(0), to, amount);
        return true;
    }

    function _burn(address from, uint256 amount) internal virtual returns(bool) {
        if (from == address(0)) {
            revert ERC20InvalidSender(from);
        }
        _update(from, address(0), amount);
        return true;
    }

    function _approve(address owner, address spender, uint amount, bool emitEvent) internal virtual {
        if (owner == address(0)) {
            revert ERC20InvalidSender(owner);
        } 
        if (spender == address(0)) {
            revert ERC20InvalidReciver(spender);
        }

        _allowances[owner][spender] = amount;

        if (emitEvent) {
            emit Approval(owner, spender, amount);
        }
    }

     function _allowence(address owner, address spender) internal view virtual returns(uint256) {
        return _allowances[owner][spender];
    }

    function _spentAllowance(address owner, address spender, uint256 amount) internal virtual {
        uint256 currentAllowence = allowence(owner, spender);

        if (currentAllowence < type(uint256).max) {
            if (currentAllowence < amount) {
                revert ERC20InvalidApproval(owner, amount, currentAllowence);
            }
            
            unchecked {
                _approve(owner, spender, currentAllowence - amount, false);
            }
        }
    }

    
}