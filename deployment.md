# Deployment Steps (Using Remix)

1. Open https://remix.ethereum.org

2. Create a new file named Voting.sol

3. Paste the smart contract code

4. Go to Solidity Compiler tab:
   - Select version 0.8.x
   - Click "Compile Voting.sol"

5. Go to Deploy & Run Transactions tab:
   - Environment: Injected Provider (MetaMask)
   - Network: Sepolia Testnet

6. Deploy the contract:
   - Enter constructor input:
     ["Alice","Bob","Charlie"]
   - Click Deploy
   - Confirm transaction in MetaMask

7. After deployment:
   - Copy contract address
   - Open it in https://sepolia.etherscan.io

8. Interact with contract:
   - Call vote("Alice")
   - Confirm transaction

9. Verify results:
   - Use getVotes("Alice")
   - Check Events tab on Etherscan