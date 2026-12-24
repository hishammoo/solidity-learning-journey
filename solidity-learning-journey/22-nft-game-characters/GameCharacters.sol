// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";


contract GameCharacterNFT is ERC721URIStorage {

    address public immutable gameManager;

    constructor() ERC721("Game Characters", "HERO") {
        gameManager = msg.sender;
    }

    modifier onlyGameManager() {
        require(msg.sender == gameManager, "Only GameManager");
        _;
    }

    // Create a new character NFT
    function mint(
        address player,
        uint256 tokenId,
        string calldata uri
    ) external onlyGameManager {

        _safeMint(player, tokenId);

        _setTokenURI(tokenId, uri);
    }

    // Update character metadata
    function updateTokenURI(
        uint256 tokenId,
        string calldata newURI
    ) external onlyGameManager {

        ownerOf(tokenId);

        _setTokenURI(tokenId, newURI);
    }
}



contract GameArena is Ownable {

    GameCharacterNFT public immutable characterNFT;

    uint256 public nextTokenId = 1;

    struct CharacterStats {
        uint256 xp;
        uint256 level;
    }

    // Token ID => Character Stats
    mapping(uint256 => CharacterStats) public characters;

    // Level => Metadata URI
    mapping(uint256 => string) public levelURIs;

    event CharacterCreated(address indexed player, uint256 indexed tokenId);

    event ExperienceAwarded(uint256 indexed tokenId, uint256 amount);

    event LevelUp(uint256 indexed tokenId, uint256 newLevel);

    constructor() Ownable(msg.sender) {
        characterNFT = new GameCharacterNFT();
    }

    // Set metadata URI for each level
    function setLevelURI(
        uint256 level,
        string calldata uri
    ) external onlyOwner {

        require(level > 0, "Invalid level");
        require(bytes(uri).length > 0, "Empty URI");

        levelURIs[level] = uri;
    }

    // Create a new character
    function mintCharacter() external returns (uint256 tokenId) {

        require(bytes(levelURIs[1]).length > 0, "Level 1 URI not set");

        tokenId = nextTokenId;
        nextTokenId++;

        characters[tokenId] = CharacterStats({
            xp: 0,
            level: 1
        });

        characterNFT.mint(msg.sender, tokenId, levelURIs[1]);

        emit CharacterCreated(msg.sender, tokenId);
    }

    // Award experience to a character
    function awardExperience(
        uint256 tokenId,
        uint256 amount
    ) external onlyOwner {

        characterNFT.ownerOf(tokenId);

        require(amount > 0, "Invalid XP");

        characters[tokenId].xp += amount;

        emit ExperienceAwarded(tokenId, amount);
    }

    // Upgrade character level
    function levelUp(uint256 tokenId) external {

        require(
            characterNFT.ownerOf(tokenId) == msg.sender,
            "Not character owner"
        );

        CharacterStats storage character = characters[tokenId];

        uint256 requiredXP = character.level * 100;

        require(character.xp >= requiredXP, "Not enough XP");

        uint256 newLevel = character.level + 1;

        string memory newURI = levelURIs[newLevel];

        require(bytes(newURI).length > 0, "Level URI not set");

        character.xp -= requiredXP;

        character.level = newLevel;

        characterNFT.updateTokenURI(tokenId, newURI);

        emit LevelUp(tokenId, newLevel);
    }
}
