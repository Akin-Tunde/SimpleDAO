// SPDX-License-Identifier: MIT
// © 2025 Your Name or Organization

pragma solidity ^0.8.0;


contract SimpleDAO {
    address public admin;
    bool public initialized;

    struct Proposal {
        string description;
        uint voteCount;
        bool executed;
    }

    Proposal[] public proposals;
    mapping(uint => mapping(address => bool)) public hasVoted;

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    function initialize() external {
        require(!initialized, "Already initialized");
        admin = msg.sender;
        initialized = true;
    }

    function createProposal(string calldata _description) external onlyAdmin {
        proposals.push(Proposal({
            description: _description,
            voteCount: 0,
            executed: false
        }));
    }

    function vote(uint proposalId) external {
        require(proposalId < proposals.length, "Invalid proposal");
        require(!hasVoted[proposalId][msg.sender], "Already voted");

        hasVoted[proposalId][msg.sender] = true;
        proposals[proposalId].voteCount += 1;
    }

    function execute(uint proposalId) external onlyAdmin {
        Proposal storage p = proposals[proposalId];
        require(!p.executed, "Already executed");
        require(p.voteCount > 0, "No votes");

        p.executed = true;
        // In a real DAO, execution would trigger actions.
    }

    function getProposalCount() external view returns (uint) {
        return proposals.length;
    }
}
