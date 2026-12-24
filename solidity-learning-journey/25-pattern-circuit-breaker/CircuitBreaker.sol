// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract InvestmentCerts {
    enum Status {AllowDeposit, AllowWithdraw}
    Status status = Status.AllowDeposit;
    uint creationTime = block.timestamp;
    mapping(address=>uint) public balances;

    function DepositCert() external payable {
        require(status == Status.AllowDeposit && msg.value > 0, "invalid operation");
        balances[msg.sender] += msg.value;
    }

    function WithdrawCert() external {
        if (status == Status.AllowDeposit && creationTime >= block.timestamp + 30 days) {
            status = Status.AllowWithdraw;
        }

        require(status == Status.AllowWithdraw && balances[msg.sender] > 0, "invalid operation");
        uint amount = balances[msg.sender];
        balances[msg.sender] = 0;
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "withdraw faild");
    }
}