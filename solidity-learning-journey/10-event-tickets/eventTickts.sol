// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract eventTickts {

uint256 public tickitPrice = 0.1 ether;
uint256 public tickits = 10;
uint256 public startTime = block.timestamp;
uint256 public lifeTime = 3;
uint256 public endTime = startTime + 1 days * lifeTime;
mapping(address => uint256) public ticketsBought;

function reservation() public payable {
    require(block.timestamp < endTime, "Reservation end");
    require(tickits>0, "tickits sold out");
    require(msg.value == tickitPrice, "you must send price of tickit");
    tickits-=1;
    ticketsBought[msg.sender] += 1;
}

function reservationCancle() public {
    require(block.timestamp < endTime, "Can not Cancle Reservation Now");
    require(ticketsBought[msg.sender] > 0, "you don't have any tickit");

    ticketsBought[msg.sender] -= 1; // update stae before send ETH = Guard against re-entrancy attack
    tickits+=1;
    
    (bool success, ) = payable(msg.sender).call{value: tickitPrice}("");
    require(success, "cancle failed");
    }

}
