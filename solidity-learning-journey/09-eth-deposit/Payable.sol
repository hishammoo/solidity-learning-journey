// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract newContract {

    mapping(address => uint256) public balances;

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) public {
        require( balances[msg.sender] >= amount, "there is no enough ETH");
        balances[msg.sender] -= amount;
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "transfer failed");
    }

}