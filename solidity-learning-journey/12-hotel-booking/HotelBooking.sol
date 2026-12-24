// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract HotelBooking {
address payable public owner;
uint256 public rooms = 10;
uint256 public roomPrice = 1 ether;
uint256 public startTime = block.timestamp;
uint256 public endTime = block.timestamp + 1 days;
mapping(address => uint256) public guest;

constructor(){owner = payable(msg.sender); }

event roomBooked(address indexed from, uint256 value);

modifier onlyOwner{
    require(msg.sender == owner, "only Owner have permission for this");
    _;
}

function booking() public payable {
    require(rooms > 0, "No Rooms available");
    require(msg.value == roomPrice, "you must send price of room");

    rooms-=1;
    guest[msg.sender]+=1;
    
    emit roomBooked(msg.sender, msg.value);
}

function bookingCancle() public {
    require(guest[msg.sender] > 0, "you don't have booking");

    guest[msg.sender]-=1;
    rooms+=1;

    (bool success, ) = payable(msg.sender).call{value: roomPrice}("");
    require(success, "cancle failed");
}

function Endbooking() public {
    require(guest[msg.sender] > 0, "you don't have booking");
    require(block.timestamp >= endTime, "your booking still active");

    guest[msg.sender]-=1;
    rooms+=1;
    }

    function theOwner(uint newPrice) public onlyOwner {
        roomPrice = newPrice * 1 ether;
    }
    
    function ownerWithdraw() public onlyOwner {
        (bool ownerWithdarw, ) = owner.call{value: address(this).balance}("");
        require(ownerWithdarw, "withdarw failed");
    }

}