// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract bankAccount{

    mapping (address=>uint) public balances;

    function deposit() public payable {
        require(msg.value > 0, "you must send ETH");
        balances[msg.sender]+=msg.value;
    }


    function withdraw(uint _amount) public {
        require(balances[msg.sender]>0, "there is no ETH in your account");
        require(balances[msg.sender] >= _amount, "there is no enough ETH");
        balances[msg.sender] -= _amount;
        (bool success, ) = payable(msg.sender).call{value: _amount}("");
        require(success, "withdraw failed");
    }


    function showAmount() public view returns (uint) {
        return balances[msg.sender];
    }
}

contract savingAccount is bankAccount {
   uint public intersetRate = 5;
    function InetersetCalc() public view returns(uint) {
        return (balances[msg.sender] *  intersetRate) / 100 ;
    }

}