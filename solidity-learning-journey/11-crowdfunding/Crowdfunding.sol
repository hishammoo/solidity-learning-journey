// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Crowdfunding { 
    address payable owner;
    uint256 public goal = 10 ether;
    uint256 public totalRaised = 0;
    uint256 public startTime = block.timestamp;
    uint256 public lifeTime = 5;
    uint256 public endTime = startTime + 1 days * lifeTime;
    mapping(address => uint256) public contributions;

    constructor() {
        owner = payable(msg.sender);
    }


    function deposit() public payable {
        require(block.timestamp < endTime, "Campaing ended");
        require(msg.value > 0, "you must send ETH");
        contributions[msg.sender] += msg.value;
        totalRaised += msg.value;
    }

    function withdarw() public {
        require(msg.sender ==owner, "only Owner can do this");
        require(block.timestamp >= endTime, "Campaing still active");
        require(totalRaised >= goal, "Goal not reached");
        
        (bool success, ) = owner.call{value: address(this).balance}("");
        require(success, "transaction failed");
    }

}