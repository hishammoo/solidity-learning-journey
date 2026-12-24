// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts/utils/math/Math.sol";


contract PlatformToken is ERC20, Ownable {
    constructor() ERC20("PlatformToken", "PFT") Ownable(msg.sender) {
        _mint(msg.sender, 1000 * 10 ** decimals());
    }

    function mint(address to, uint amount) external onlyOwner{
        _mint(to, amount);
    }

    function burn(uint amount) external {
        _burn(msg.sender, amount);
    }    
}


contract thePlatForm is ReentrancyGuard {
    using SafeERC20 for IERC20;
    IERC20 public immutable token;
    address public immutable feeRecipient;

    uint public constant FEE_BPS = 300;
    uint public constant BPS_DENOMINATOR = 10000;
    uint public constant REVIEW_PERIOD = 7 days;
    uint public constant MAX_JOB_DURATION = 30 days;

    enum Status{
        None,
        Funded,
        Submitted,
        Completed,
        Refunded
    }

    struct JOP {
        address client;
        address freelancer;
        uint amount;
        uint deadline;
        uint submittedAt;
        Status status;
    }

    mapping(uint => JOP) public jops;
    uint nextJopId = 1;

    event JopCreated(uint indexed jopID, address indexed client, address indexed freelancer, uint amount, uint deadline);
    event JopSubmitted(uint indexed jopID, uint submittedAt);
    event JobPaid(uint indexed jopID, address indexed freelancer, uint payout, uint fee);
    event JobRefunded(uint indexed jopID, address indexed client, uint amount);

    constructor(address tokenAddress, address _feeRecipient) {
        require(tokenAddress != address(0), "invalid address");
        require(tokenAddress.code.length > 0, "not contract");
        token = IERC20(tokenAddress);
        feeRecipient = _feeRecipient;
    }
    
    function createJop(address freelancer, uint duration, uint amount) external nonReentrant returns(uint jopID){
        require(freelancer != address(0), "invalid address");
        require(freelancer != msg.sender, "invalid address");
        require(duration != 0 && duration <= MAX_JOB_DURATION, "invalid duration");
        require(amount != 0, "invalid amount");
        
        jopID = nextJopId++;
        uint deadline = block.timestamp + duration;

        token.safeTransferFrom(msg.sender, address(this), amount);      // that's reason of using --> IERC20 public immutable token;

        jops[jopID] = JOP({
         client : msg.sender,
         freelancer: freelancer,
         amount: amount,
         deadline: deadline,
         submittedAt: 0,
         status: Status.Funded
        });

        emit JopCreated(jopID, msg.sender, freelancer, amount, deadline);
    }
    
    function SubmitJop(uint jopID) external {

        JOP storage jop = jops[jopID];

        require(jop.status == Status.Funded, "invalid jop");
        require(msg.sender == jop.freelancer, "you are not freelancer");
        require(block.timestamp <= jop.deadline, "deadline pass");

        jop.submittedAt = block.timestamp;
        jop.status = Status.Submitted;

        emit JopSubmitted(jopID, jop.submittedAt);
    }

    function approveJop(uint jopID) external nonReentrant {

        JOP storage jop = jops[jopID];

        require(msg.sender == jop.client, "you are not client");
        require(jop.status == Status.Submitted, "jop not submitted");

        jop.status = Status.Completed;
        _payforFreelancer(jopID, jop);
    }

    function claimAfterReviewPeriod(uint jopID) external nonReentrant {

        JOP storage jop = jops[jopID];

        require(msg.sender == jop.freelancer, "you are not freelancer");
        require(jop.status == Status.Submitted, "jop not submitted");
        require(block.timestamp >= jop.submittedAt + REVIEW_PERIOD, "review period not edned");

        jop.status = Status.Completed;
        _payforFreelancer(jopID, jop);
    }

    function refundExpiredJob(uint jopID) external nonReentrant {
        
        JOP storage jop = jops[jopID];

        require(msg.sender == jop.client, "you are not client");
        require(block.timestamp >= jop.deadline, "deadline not ended");
        require(jop.status == Status.Funded, "invali jop status");

        token.safeTransfer(jop.client, jop.amount);     // that's reason of using --> IERC20 public immutable token;
        jop.status = Status.Completed;

        emit JobRefunded(jopID, jop.client, jop.amount);
    }

    function _payforFreelancer(uint jopID, JOP storage jop) internal {
        uint256 fee = Math.mulDiv(
            jop.amount,
            FEE_BPS,
            BPS_DENOMINATOR
        );

        uint256 payout = jop.amount - fee;

        token.safeTransfer(jop.freelancer, payout);     // that's reason of using --> IERC20 public immutable token;

        if (fee > 0) {
            token.safeTransfer(feeRecipient, fee);      // that's reason of using --> IERC20 public immutable token;
        }

        emit JobPaid(jopID, jop.freelancer, payout, fee);
    }
}