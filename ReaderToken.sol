// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20; // Versão exigida [cite: 39]

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

// Nome do Token: ReaderToken | Símbolo: READ
contract ReaderToken is ERC20, Ownable {
    
    constructor(address initialOwner) 
        ERC20("ReaderToken", "READ") 
        Ownable(initialOwner) 
    {}

    // Função para criar novos tokens (ex: quando o usuário termina de ler)
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}