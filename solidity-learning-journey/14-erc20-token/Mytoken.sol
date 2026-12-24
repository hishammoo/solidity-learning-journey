// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/token/ERC20/ERC20.sol";
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/access/Ownable.sol";

contract Mytoken is ERC20, Ownable{
    constructor(string memory name, string memory symbol) ERC20(name, symbol) Ownable(msg.sender) {
        _mint(msg.sender, 10000 * 10 ** decimals());
    }


    function mint(address account, uint256 value) external onlyOwner{
        _mint(account, value * 10 ** decimals());
    }


    function burn(uint256 amount) external {
        _burn(msg.sender, amount * 10 ** decimals());
    }

}
