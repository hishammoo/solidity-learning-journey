// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/access/AccessControl.sol";
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/access/Ownable.sol";


contract Agancy is AccessControl, Ownable {

    // Access Control Role Based:

    bytes32 public constant MANAGER = keccak256("MANAGER");
    bytes32 public constant TEAM_LEADER = keccak256("TEAM_LEADER");
    bytes32 public constant SELLER = keccak256("SELLER");
    bytes32 public constant EDITOR = keccak256("EDITOR");
    bytes32 public constant REVIEWER = keccak256("REVIEWER");

    constructor() Ownable(msg.sender) {
        _grantRole(DEFAULT_ADMIN_ROLE, msg.sender);
        _grantRole(MANAGER, msg.sender);
    }


    function ListSales() external onlyRole(SELLER){
    }

    function ListEdits() external onlyRole(EDITOR){
    }

    function ListReviews() external onlyRole(REVIEWER){
    }
}