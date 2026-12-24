// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Employee{
     string public name;
     uint public ID;    
    function employeeData(string memory _name, uint _ID) public {
        name = _name;
        ID = _ID;
    }
}

contract AccessControl {
    function permissions() pure public returns(string memory) {
        return "you need high level permission to do this 'Onlly admins'";
    }
}

contract Manager is  Employee, AccessControl{
    string public role = "manager";
    function onlyManager()pure public returns(string memory) {
         return "welcome Manager";

    }

}