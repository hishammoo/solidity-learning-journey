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


contract TheProxy{
    address public implementation;
    address public admin;

    constructor() {
        admin = msg.sender;
    }


    fallback() external payable  {
        _delegate(implementation);
     }

     receive() external payable { 
        _delegate(implementation);
     }


    function _delegate(address _implementation) internal virtual {

    assembly {

        calldatacopy(0, 0, calldatasize())

        let result := delegatecall(gas(), _implementation, 0, calldatasize(), 0, 0)

        returndatacopy(0, 0, returndatasize())

        switch result
        case 0 { revert(0, returndatasize()) }
        default { return(0, returndatasize()) }
        }
      
    }

    function UpgradeContract(address _implementation) external {
        require(admin == msg.sender, "not authorize");
        implementation = _implementation;
     }

}
