// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

contract HeshToken is ERC20, Ownable{

    constructor() ERC20("heshToken", "HTK") Ownable(msg.sender){
        _mint(msg.sender, 1000 * 10 ** decimals());
    }

    function mint(address to, uint amount) external onlyOwner{
        _mint(to, amount * 10 ** decimals());
    }

    function burn(uint amount) external {
        _burn(msg.sender, amount * 10 ** decimals());
    }

}

contract BankTokens {
    
    using SafeERC20 for IERC20;

    IERC20 public immutable token;

    constructor(address tokenAddress){
        require(tokenAddress != address(0), "not valid address");
        require(tokenAddress.code.length > 0, "it's not contract");
        token = IERC20(tokenAddress);
    }

    mapping(address => uint) public balances;

    event deposited(address indexed account, uint amount);
    event withdrawn(address indexed account, uint amount);

    function deposit(uint amount) external {
        require(amount > 0, "invalid operation");

        token.safeTransferFrom(msg.sender, address(this), amount);      // that's reason of using --> IERC20 public immutable token;

        balances[msg.sender] += amount;

        emit deposited(msg.sender, amount);
    }

    function withdraw(uint amount) external {
        require(amount > 0, "invalid operation");
        require(balances[msg.sender] >= amount, "amount not enough");

        balances[msg.sender] -= amount;
        token.safeTransfer(msg.sender, amount);     // that's reason of using --> IERC20 public immutable token;

        emit withdrawn(msg.sender, amount);
    }

    function checkBalances() view external returns(uint){
        return balances[msg.sender];
    }

    function BankTokenBalance() view external returns(uint){
        return token.balanceOf(address(this));      // that's reason of using --> IERC20 public immutable token;
    }

} 