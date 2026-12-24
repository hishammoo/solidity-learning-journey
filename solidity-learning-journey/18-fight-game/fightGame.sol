// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";


contract GameTokens is ERC20, Ownable{
    constructor() ERC20("GameTokens", "GTk") Ownable(msg.sender){
        _mint(msg.sender, 1000 * 10 ** decimals());
    }

    function mint(address account, uint amount) external onlyOwner {
        _mint(account, amount * 10 ** decimals());
    }

    function burn(uint amount) external {
        _burn(msg.sender, amount * 10 ** decimals());
    }
}


contract TheGame is ReentrancyGuard {
    using SafeERC20 for IERC20;

    IERC20 public immutable token;
    address public immutable treasury;

    uint256 public constant WAITING_TIME = 10 seconds;
    uint256 public constant CHARACTER_COST = 2 * 10**18;
    uint256 public constant MATCH_COST = 1 * 10**18;

    uint256 public constant MAX_HEALTH = 100;
    uint256 public constant ATTACK_DAMAGE = 20;
    uint256 public constant HEAL_AMOUNT = 10;

    enum PlayerStatus {
        Offline,
        Online,
        Waiting,
        InGame
    }

    enum MatchStatus {
        None,
        Waiting,
        Active,
        Finished,
        Rejected,
        Expired
    }

    struct Player {
        string name;
        uint256 health;
        uint256 level;
        bool defending;
        PlayerStatus status;
    }

    struct GameMatch {
        address creator;
        address opponent;
        address currentTurn;
        address winner;
        uint256 invitationDeadline;
        MatchStatus status;
    }

    mapping(address => Player) public character;
    mapping(uint256 => GameMatch) public matches;

    uint256 public nextMatchId = 1;

    event CharacterCreated(address indexed player, string name);
    event MatchCreated(
        uint256 indexed matchId,
        address indexed creator,
        address indexed opponent,
        uint256 deadline
    );
    event MatchStarted(uint256 indexed matchId);
    event MatchRejected(uint256 indexed matchId);
    event MatchExpired(uint256 indexed matchId);
    event AttackPerformed(
        uint256 indexed matchId,
        address indexed attacker,
        address indexed defender,
        uint256 damage
    );
    event DefenseActivated(uint256 indexed matchId, address indexed player);
    event Healed(uint256 indexed matchId, address indexed player, uint256 amount);
    event MatchFinished(
        uint256 indexed matchId,
        address indexed winner,
        uint256 prize
    );

    constructor(address tokenAddress, address treasuryAddress) {
        require(tokenAddress != address(0), "Invalid token");
        require(tokenAddress.code.length > 0, "Not a contract");
        require(treasuryAddress != address(0), "Invalid treasury");

        token = IERC20(tokenAddress);
        treasury = treasuryAddress;
    }

    modifier onlyCurrentTurn(uint256 matchId) {
        GameMatch storage game = matches[matchId];

        require(game.status == MatchStatus.Active, "Match not active");
        require(game.currentTurn == msg.sender, "Not your turn");

        _;
    }

    function createCharacter(string calldata name) external nonReentrant {
        require(
            character[msg.sender].status == PlayerStatus.Offline,
            "Character already exists"
        );
        require(bytes(name).length > 0, "Empty name");

        token.safeTransferFrom(msg.sender, treasury, CHARACTER_COST);       // that's reason of using --> IERC20 public immutable token;

        character[msg.sender] = Player({
            name: name,
            health: MAX_HEALTH,
            level: 1,
            defending: false,
            status: PlayerStatus.Online
        });

        emit CharacterCreated(msg.sender, name);
    }

    function createMatch(address opponent)
        external
        nonReentrant
        returns (uint256 matchId)
    {
        require(opponent != address(0), "Invalid opponent");
        require(opponent != msg.sender, "Cannot challenge yourself");
        require(
            character[msg.sender].status == PlayerStatus.Online,
            "You are not available"
        );
        require(
            character[opponent].status == PlayerStatus.Online,
            "Opponent is not available"
        );

        matchId = nextMatchId++;

        matches[matchId] = GameMatch({
            creator: msg.sender,
            opponent: opponent,
            currentTurn: address(0),
            winner: address(0),
            invitationDeadline: block.timestamp + WAITING_TIME,
            status: MatchStatus.Waiting
        });

        character[msg.sender].status = PlayerStatus.Waiting;
        character[opponent].status = PlayerStatus.Waiting;

        token.safeTransferFrom(msg.sender, address(this), MATCH_COST);      // that's reason of using --> IERC20 public immutable token;

        emit MatchCreated(
            matchId,
            msg.sender,
            opponent,
            block.timestamp + WAITING_TIME
        );
    }

    function acceptMatch(uint256 matchId) external nonReentrant {
        GameMatch storage game = matches[matchId];

        require(game.status == MatchStatus.Waiting, "Not waiting");
        require(msg.sender == game.opponent, "Not the invited player");
        require(
            block.timestamp <= game.invitationDeadline,
            "Invitation expired"
        );

        _startMatch(matchId);

        token.safeTransferFrom(msg.sender, address(this), MATCH_COST);      // that's reason of using --> IERC20 public immutable token;
    }

    function _startMatch(uint256 matchId) internal {
        GameMatch storage game = matches[matchId];

        game.status = MatchStatus.Active;
        game.currentTurn = game.creator;

        character[game.creator].status = PlayerStatus.InGame;
        character[game.opponent].status = PlayerStatus.InGame;

        character[game.creator].health = MAX_HEALTH;
        character[game.opponent].health = MAX_HEALTH;

        character[game.creator].defending = false;
        character[game.opponent].defending = false;

        emit MatchStarted(matchId);
    }

    function rejectMatch(uint256 matchId) external nonReentrant {
        GameMatch storage game = matches[matchId];

        require(game.status == MatchStatus.Waiting, "Not waiting");
        require(msg.sender == game.opponent, "Not the invited player");
        require(
            block.timestamp <= game.invitationDeadline,
            "Invitation expired"
        );

        game.status = MatchStatus.Rejected;

        character[game.creator].status = PlayerStatus.Online;
        character[game.opponent].status = PlayerStatus.Online;

        token.safeTransfer(game.creator, MATCH_COST);       // that's reason of using --> IERC20 public immutable token;

        emit MatchRejected(matchId);
    }

    function expireMatch(uint256 matchId) external nonReentrant {
        GameMatch storage game = matches[matchId];

        require(game.status == MatchStatus.Waiting, "Not waiting");
        require(
            block.timestamp > game.invitationDeadline,
            "Invitation still active"
        );

        game.status = MatchStatus.Expired;

        character[game.creator].status = PlayerStatus.Online;
        character[game.opponent].status = PlayerStatus.Online;

        token.safeTransfer(game.creator, MATCH_COST);       // that's reason of using --> IERC20 public immutable token;

        emit MatchExpired(matchId);
    }

    function attack(uint256 matchId)
        external
        nonReentrant
        onlyCurrentTurn(matchId)
    {
        GameMatch storage game = matches[matchId];

        address defenderAddress =
            msg.sender == game.creator ? game.opponent : game.creator;

        Player storage defender = character[defenderAddress];

        uint256 damage = ATTACK_DAMAGE;

        if (defender.defending) {
            damage = damage / 2;
            defender.defending = false;
        }

        if (damage >= defender.health) {
            defender.health = 0;
        } else {
            defender.health -= damage;
        }

        emit AttackPerformed(
            matchId,
            msg.sender,
            defenderAddress,
            damage
        );

        if (defender.health == 0) {
            _finishMatch(matchId, msg.sender);
        } else {
            _switchTurn(game);
        }
    }

    function defense(uint256 matchId)
        external
        nonReentrant
        onlyCurrentTurn(matchId)
    {
        Player storage fighter = character[msg.sender];

        require(!fighter.defending, "Defense already active");

        fighter.defending = true;

        emit DefenseActivated(matchId, msg.sender);

        _switchTurn(matches[matchId]);
    }

    function heal(uint256 matchId)
        external
        nonReentrant
        onlyCurrentTurn(matchId)
    {
        Player storage fighter = character[msg.sender];

        require(fighter.health > 0, "You are defeated");
        require(fighter.health < MAX_HEALTH, "Health is full");

        uint256 amount = HEAL_AMOUNT;
        uint256 missingHealth = MAX_HEALTH - fighter.health;

        if (amount > missingHealth) {
            amount = missingHealth;
        }

        fighter.health += amount;

        emit Healed(matchId, msg.sender, amount);

        _switchTurn(matches[matchId]);
    }

    function _switchTurn(GameMatch storage game) internal {
        game.currentTurn =
            msg.sender == game.creator ? game.opponent : game.creator;
    }

    function _finishMatch(uint256 matchId, address winner) internal {
        GameMatch storage game = matches[matchId];

        game.status = MatchStatus.Finished;
        game.winner = winner;

        character[game.creator].status = PlayerStatus.Online;
        character[game.opponent].status = PlayerStatus.Online;

        character[game.creator].defending = false;
        character[game.opponent].defending = false;

        uint256 prize = MATCH_COST * 2;

        token.safeTransfer(winner, prize);      // that's reason of using --> IERC20 public immutable token;

        emit MatchFinished(matchId, winner, prize);
    }
}
