**Project Title**



Blockchain Voting System (Smart Contract on Sepolia Testnet)



**Description**



This project implements a simple decentralized voting system using Solidity. Users can vote for predefined candidates, and each vote is recorded on the blockchain. The system ensures only valid candidates can receive votes and provides transparency through blockchain events.





**Contract Summary**



**State Variables**



*mapping(string => uint) public votes;   // stores vote count for each candidate*

*string\[] public candidates;             // list of valid candidates*



Functions

* vote(string candidate)

\- Allows users to vote (changes state)

* getVotes(string candidate)

\-Returns total votes (read-only)

* validCandidate(string candidate)

\-Checks if candidate exists





**Event**

*event Voted(string candidate, uint totalVotes);*

\-Logs every vote on blockchain





**Validation Rule**

*require(validCandidate(candidate), "Invalid candidate");*

\-Prevents voting for invalid names





**How to Compile, Deploy, Run (Remix)**

1. Open Remix: https://remix.ethereum.org
2. Create file: Voting.sol
3. Paste your contract code
4. Go to **Solidity Compiler**
-Select version 0.8.x
-Click **Compile Voting.sol**
5. Go to **Deploy \& Run**
-Environment: **Injected Provider (MetaMask)**
-Network: **Sepolia**
6. Deploy:
-Enter candidates:



\["Alice","Bob","Charlie"]

\-Click **Deploy**

\-Confirm in MetaMask



**Testnet Used**

Sepolia Testnet



**Deployed Contract Details**

*0x6377E34F5851069825b473F25DcA83f9D2Bac69b*



**Deployment Transaction**

*0x71d1808000b01538b21d3263e60863499c73e250f1ae1b8aa5c34b68bb3f4c54*



**Interaction Transaction (Vote)**

*0xcb666a8a9e6148022a478513de875cfc390934bec4287ad66f0d9281a3e138c8*





**Explorer Links**

**Contract:**

*https://sepolia.etherscan.io/address/0x6377E34F5851069825b473F25DcA83f9D2Bac69b*



**Deployment TX:**

*https://sepolia.etherscan.io/tx/0x71d1808000b01538b21d3263e60863499c73e250f1ae1b8aa5c34b68bb3f4c54*



**Interaction TX:**

*https://sepolia.etherscan.io/tx/0xcb666a8a9e6148022a478513de875cfc390934bec4287ad66f0d9281a3e138c8*







**Demo Instructions** 

During presentation, I will show:



1. Smart contract code in Remix
2. Contract deployed on Sepolia
3. Open contract address on Etherscan
4. Perform a vote transaction (e.g., vote for Alice)
5. Show transaction hash, gas used, and block number
6. Show updated vote count using getVotes()
7. Show event logs in Etherscan





