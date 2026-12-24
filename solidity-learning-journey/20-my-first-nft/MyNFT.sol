// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/access/Ownable.sol";

contract MyNFT is ERC721URIStorage, Ownable {

    uint private tokenIDcounter = 1;

    constructor() ERC721("Hesh NFT", "HNFT") Ownable(msg.sender) {

    }

    function mint(string memory jsonURI) external onlyOwner returns(uint) {
       uint newTokenId = tokenIDcounter;
       _safeMint(msg.sender, newTokenId);
       _setTokenURI(newTokenId, jsonURI);
       tokenIDcounter++;
       return newTokenId;
    }

    
}