// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract FluNFT is ERC721, Ownable {

    uint256 private _nextTokenId;
    string private _baseTokenURI; 

    constructor(
        address initialOwner,
        string memory baseURI
    )
        ERC721("FluNFT", "FLU")
        Ownable(initialOwner)
    {
        _baseTokenURI = baseURI;
    }

    /**
     * @dev Função para criar novos tokens.
     * Só o Dono pode chamar (onlyOwner).
     */
    function safeMint(address to) public onlyOwner {
        uint256 tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
    }

    /**
     * @dev Função que o Etherscan chama.
     * Retorna o link para o JSON do seu NFT.
     */
    function tokenURI(uint256 tokenId)
        public
        view
        override(ERC721)
        returns (string memory)
    {
        super.tokenURI(tokenId); // Deixa o ERC721 verificar se o token existe
        return _baseTokenURI;
    }
}
