# Projeto II - Protótipo de NFT (ERC-721)

Este repositório contém o código-fonte do Projeto II para a disciplina **SSC0958 - Blockchain e Criptomoedas**.

O projeto consiste em um contrato inteligente (Smart Contract) de NFT (Non-Fungible Token) funcional, implantado na rede de testes Sepolia.

## 🎯 Objetivo do Projeto

O objetivo foi aplicar os conceitos do Seminário I, desenvolvendo um contrato que fosse seguro, "mintável" e com metadados funcionais hospedados no IPFS.

## 🛠️ Tecnologias Utilizadas

* **Solidity (`^0.8.20`)**: Linguagem de programação para o contrato.
* **Ethereum (Sepolia)**: Rede de testes utilizada para o deploy.
* **OpenZeppelin**: Biblioteca de contratos auditados (ERC721, Ownable) para segurança.
* **Remix IDE**: Ambiente de desenvolvimento para compilação e deploy.
* **MetaMask**: Carteira digital para gerenciamento de conta e assinatura de transações.
* **IPFS (Pinata)**: Armazenamento descentralizado dos metadados (imagem e JSON).
* **Etherscan**: Ferramenta de exploração e verificação do contrato na blockchain.

## ⚙️ Funcionalidades do Contrato (`FluNFT.sol`)

* **Padrão ERC-721**: Define o nome (`FluNFT`) e o símbolo (`FLU`).
* **`Ownable`**: Apenas o dono do contrato (o implantador) pode criar novos tokens.
* **`safeMint(address to)`**: Função de produção para criar novos NFTs.
* **`tokenURI(tokenId)`**: Função essencial que retorna o link dos metadados (`baseURI` do IPFS).

## 🔍 Como Verificar na Rede

1.  **Contrato Verificado:** O contrato está implantado e verificado no Etherscan (Sepolia).
2.  **Mintar:** A função `safeMint` pode ser chamada pelo dono do contrato.
3.  **Verificar Metadados:** A função `tokenURI` (na aba "Read Contract" do Etherscan) retorna publicamente o link do IPFS para o `metadata.json` do token.

## 👨‍💻 Autor

* **Henrique Vilela Zucoloto** - NUSP 14578515
