// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract ReaderNFT is ERC721Enumerable, Ownable {
    uint256 public nextTokenId;
    
    // Mapeamento para guardar quais IDs são de livros "Épicos" (+500 pags)
    mapping(uint256 => bool) public isEpicBook;

    constructor(address initialOwner) 
        ERC721("ReaderAchievement", "RBOOK") 
        Ownable(initialOwner) 
    {}

    // Função de Mint com a lógica das páginas
    function mintAchievement(address to, uint256 pages) public onlyOwner {
        uint256 tokenId = nextTokenId;
        _safeMint(to, tokenId);
        
        if (pages >= 500) {
            isEpicBook[tokenId] = true;
        }
        
        nextTokenId++;
    }
}