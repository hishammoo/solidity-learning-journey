// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TheOld {
    address public implementation;
    address public admin;
    uint public number = 0;

    function increase() public {
        number += 1;
    }

    function getNum() view public returns(uint) {
        return number; 
    }
}


contract TheNew {
    address public implementation;
    address public admin;
    uint public number = 0;

    function increase() public {
        number += 1;
    }

    function getNum() view public returns(uint) {
        return number; 
    }

    function decrease() public {
        number -= 1;
    }
}


contract SimpleProxy{
    address public implementation;
    address public admin;

    constructor(address _implementation) {
        implementation = _implementation;
        admin = msg.sender;
    }

    fallback() external {
        (bool success, bytes memory result) = implementation.delegatecall(msg.data);

        require(success);

        assembly{
            return(add(result, 32), mload(result))
        }
     }

     function UpgradeContract(address _implementation) external {
        require(admin == msg.sender, "not authorize");
        implementation = _implementation;
     }
}
