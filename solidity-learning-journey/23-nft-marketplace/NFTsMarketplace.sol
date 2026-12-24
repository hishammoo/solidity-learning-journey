// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract NFTCollection is ERC721URIStorage, Ownable {

    uint256 private nextTokenId = 1;

    constructor() ERC721("My Collection", "MYNFT") Ownable(msg.sender) {  
    }

    function mint(address to, string calldata uri)
        external
        onlyOwner
        returns (uint256)
    {
        uint256 tokenId = nextTokenId;
        nextTokenId++;

        _safeMint(to, tokenId);
        _setTokenURI(tokenId, uri);

        return tokenId;
    }
}


contract NFTMarketplace {

    struct Listing {
        address seller;
        uint256 price;
    }

    // NFT Address => Token ID => Listing
    mapping(address => mapping(uint256 => Listing)) public listings;

    // Seller => Withdrawable ETH
    mapping(address => uint256) public pendingWithdrawals;

    uint256 private _status = 1;

    modifier nonReentrant() {
        require(_status == 1, "Reentrant call");
        _status = 2;
        _;
        _status = 1;
    }

    event ItemListed(
        address indexed nft,
        uint256 indexed tokenId,
        address seller,
        uint256 price
    );

    event ItemSold(
        address indexed nft,
        uint256 indexed tokenId,
        address seller,
        address buyer,
        uint256 price
    );

    event ListingCancelled(
        address indexed nft,
        uint256 indexed tokenId
    );

    // List NFT for sale
    function listItem(
        address nft,
        uint256 tokenId,
        uint256 price
    ) external {

        require(price > 0, "Invalid price");

        IERC721 token = IERC721(nft);       // allow me to use functions inside "IERC721" like ownerOf, getApproved, isApprovedForAll, safeTransferFrom,..

        require(
            token.ownerOf(tokenId) == msg.sender,       // that's reason of using --> IERC721 token = IERC721(nft);
            "Not NFT owner"
        );

        require(
            token.getApproved(tokenId) == address(this) ||          // that's reason of using --> IERC721 token = IERC721(nft);
            token.isApprovedForAll(msg.sender, address(this)),
            "Marketplace not approved"
        );

        require(
            listings[nft][tokenId].seller == address(0),
            "Already listed"
        );

        listings[nft][tokenId] = Listing(msg.sender, price);

        emit ItemListed(nft, tokenId, msg.sender, price);
    }

    // Buy NFT
    function buyItem(
        address nft,
        uint256 tokenId
    ) external payable nonReentrant {

        Listing memory item = listings[nft][tokenId];

        require(item.seller != address(0), "Not listed");
        require(msg.sender != item.seller, "Cannot buy own NFT");
        require(msg.value == item.price, "Incorrect payment");

        IERC721 token = IERC721(nft);

        require(
            token.ownerOf(tokenId) == item.seller,      // that's reason of using --> IERC721 token = IERC721(nft);
            "Seller no longer owns NFT"
        );

        delete listings[nft][tokenId];

        pendingWithdrawals[item.seller] += msg.value;

        token.safeTransferFrom(         // that's reason of using --> IERC721 token = IERC721(nft);
            item.seller,
            msg.sender,
            tokenId
        );

        emit ItemSold(
            nft,
            tokenId,
            item.seller,
            msg.sender,
            item.price
        );
    }

    // Cancel listing
    function cancelListing(
        address nft,
        uint256 tokenId
    ) external {

        Listing memory item = listings[nft][tokenId];

        require(item.seller == msg.sender, "Not seller");

        delete listings[nft][tokenId];

        emit ListingCancelled(nft, tokenId);
    }

    // Withdraw earned ETH
    function withdrawProceeds() external nonReentrant {

        uint256 amount = pendingWithdrawals[msg.sender];

        require(amount > 0, "Nothing to withdraw");

        pendingWithdrawals[msg.sender] = 0;

        (bool success, ) = payable(msg.sender).call{value: amount}("");

        require(success, "Withdrawal failed");
    }
}
