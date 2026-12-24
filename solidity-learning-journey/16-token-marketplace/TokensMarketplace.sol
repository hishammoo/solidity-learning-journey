// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract TokenMarkt is ERC20, Ownable {
    constructor() ERC20("TokenMarkT", "TMT") Ownable(msg.sender) {
        _mint(msg.sender, 1000 * 10 ** decimals());
    }

    function mint(address to, uint amount) external onlyOwner {
        _mint(to, amount * 10 ** decimals());
    }

    function burn(uint amount) external {
        _burn(msg.sender, amount * 10 ** decimals());
    }
}


contract TokenMarktplace is ReentrancyGuard {
    using SafeERC20 for IERC20;
    IERC20 public immutable token;      // allow me to use "SafeERC20" functions

    struct Account{
        uint deposited;
        uint unlockAt;
    }

    mapping(address => Account) public balances;

    event theDeposits(address indexed user, uint amount);
    event theWithdraws(address indexed user, uint amount);
    event DepositsTransferred(address indexed from, address indexed to, uint amount);
    event Locked(address indexed user, uint256 unlockAt);

    constructor(address tokenAddress) {
        require(tokenAddress != address(0), "address not valid");
        require(tokenAddress.code.length > 0, "it's not contract");
        token = IERC20(tokenAddress);
    }

    function lockAccount(uint lockDuration)  external {
        uint _lockDuration = lockDuration * 1 days;

        require(balances[msg.sender].deposited > 0, "you don't have balance");
        require(_lockDuration > 0 && _lockDuration <= 90 days, "invalid period");

        uint newUnlockAt = block.timestamp + _lockDuration;

        require(newUnlockAt > balances[msg.sender].unlockAt, "Cannot shorten lock"); // so the user cannot shorten a lock they already set
        balances[msg.sender].unlockAt = newUnlockAt;    // store the lock time in the struct mapping, to check it on withdraw and other operations

        emit Locked(msg.sender, newUnlockAt);
    }


    function deposit(uint amount) external nonReentrant {
        require(amount > 0, "invalid amount");
        token.safeTransferFrom(msg.sender, address(this), amount);      // that's reason of using --> IERC20 public immutable token;
        balances[msg.sender].deposited += amount;
        emit theDeposits(msg.sender, amount);
    }
    

    function withdraw(uint amount) external nonReentrant {
        require(block.timestamp >= balances[msg.sender].unlockAt, "account locked");
        require(amount > 0, "invalid amount");
        require(amount <= balances[msg.sender].deposited, "balance not enough");

        balances[msg.sender].deposited -= amount;
        token.safeTransfer(msg.sender, amount);         // that's reason of using --> IERC20 public immutable token;
        emit theWithdraws(msg.sender, amount);
    }


    function tokenTransfer(address to, uint amount) external {
        require(block.timestamp >= balances[msg.sender].unlockAt, "account locked");
        require(amount > 0, "invalid amount");
        require(amount <= balances[msg.sender].deposited, "balance not enough");
        require(to != address(0), "invalid address");
        require(to != msg.sender, "invalid address");
        require(to != address(this), "invalid recipient");

        balances[msg.sender].deposited -= amount;
        balances[to].deposited += amount;
        emit DepositsTransferred(msg.sender, to, amount);
    }    


    function marketTokens() external view returns(uint) {
        return token.balanceOf(address(this));              // that's reason of using --> IERC20 public immutable token;
    }


}