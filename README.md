# Sui_BlockChain_SmartContracts

---

## 🧩 Project Overview
This repository contains smart contracts developed for the **Sui blockchain** platform.  
It serves as a foundation for deploying and experimenting with smart contracts written in **Move**, the programming
language used by Sui. 

It currently includes examples such as:
- A **Guestbook** contract (users can write messages on-chain)
- A **Tip Jar** contract (users can send small SUI token tips)

---

## 🚀 Features
- Smart contract modules written in the **Move** language  
- Example applications demonstrating on-chain logic  
- Clean and modular code suitable for **learning** and **extension**  
- Ready to compile and deploy with the **Sui CLI**

---


Each folder includes Move source files (`.move`) and may include configuration files for
compiling and deploying to the Sui devnet or testnet.

---

## 🧰 Getting Started

### Prerequisites
Before you begin, make sure you have:
- Installed the [Sui CLI](https://docs.sui.io/)  
- Access to a **local Sui devnet** or **testnet**
- Familiarity with the **Move language** and basic blockchain concepts
- A shell environment (Linux/macOS/WSL recommended)

---

### Installation / Setup
1. Clone the repository:
   ```bash
   git clone https://github.com/HCCJPR/Sui_BlockChain_SmartContracts.git
   cd Sui_BlockChain_SmartContracts

2. Navigate to one of the smart contract modules:
    ```bash
    cd guestbook

3. Compile the Move module:
    ```bash
    sui move build

4. Publish (deploy) the module to a devnet or testnet:
    ```bash
    sui client publish --path . --gas-budget 10000 --network devnet

5. To make a transaction using this function, you can find an example in
guestbook folder ***creat_transaction.sh*** file.
