// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Voting {
// This stores vote counts for each candidate
    mapping(string => uint) public votes;
    string[] public candidates; // List of valid candidates

    event Voted(string candidate, uint totalVotes); // Event defines what data to log
// Initializes the contract with candidate names
    constructor(string[] memory _candidates) {
        candidates = _candidates;
    }
/*
This function allows users to vote.
It also validates the candidate.
*/
    function vote(string memory candidate) public {
        require(validCandidate(candidate), "Invalid candidate");
        votes[candidate]++;
        emit Voted(candidate, votes[candidate]); // Emit actually records it on bc when vote happens
    }
//Checks whether the given candidate exists in the candidates list
  // Loop through all candidates
    function validCandidate(string memory candidate) public view returns (bool) {
        for (uint i = 0; i < candidates.length; i++) {
             // Compare candidate names using hash (since direct string comparison is not allowed)
            if (keccak256(bytes(candidates[i])) == keccak256(bytes(candidate))) {
                return true;
            }
        }
        return false;
    }

// Returns the total number of votes for a given candidate
    function getVotes(string memory candidate) public view returns (uint) {
        return votes[candidate]; // Fetch vote count from the mapping
    }
}