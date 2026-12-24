// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/*
Attendance System:
- mapping to know whether a person attended
- array to store everyone who attended
- markAttendance records attendance
- numOfAttend returns the attendance count
- resetAttendance clears the attendance
- checkAttend checks whether a given address attended
*/

contract AttendanceSystem{

mapping (address => bool) public attendToDay;

address[] public addressAttend;

function markAttendance() public {
if (attendToDay[msg.sender] == false) {
    attendToDay[msg.sender] = true;
    
    addressAttend.push(msg.sender);
    }
}

function numOfAttend() public view returns(uint) {
    return addressAttend.length;
}

function resetAttendance() public {

/*
- loop over all attendees
- set them back to false in the mapping
- then delete the array
*/

    for (uint i = 0; i < addressAttend.length; i++) {
        attendToDay[addressAttend[i]] = false;
    }
    delete addressAttend;
}

function checkattend(address user) public view returns(bool) {
    user = msg.sender;
    if (attendToDay[user] == true) {
        return true;
    }else {
        return false;
    }
     // Instead of the if statement we could write: return attendToDay[user];
}

}