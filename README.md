# Decentralized Reputation Score (Gitcoin-style)

A professional-grade implementation for Sybil-resistance and digital identity. This repository allows projects to distinguish between unique humans and bot farms. By aggregating "Stamps" (attestations of activity), the contract calculates a weighted reputation score.

## Core Features
* **Weighted Scoring:** Different activities (e.g., holding an ENS name vs. having a GitHub account) carry different weights.
* **Expiration Logic:** Reputation decays over time, requiring users to stay active to maintain their score.
* **EAS Integration:** Built to consume Ethereum Attestation Service (EAS) schemas for standardized claims.
* **Flat Architecture:** Single-directory layout for the Score Provider, Stamp Registry, and Weight Controller.



## Logic Flow
1. **Attest:** A user provides proof of an account (e.g., via a ZK-proof or signed message).
2. **Stamp:** The contract records a "Stamp" for that specific provider.
3. **Calculate:** The engine sums the weights of all active stamps.
4. **Gate:** A DAO or Airdrop contract queries `getScore(user)` to permit or deny access.

## Setup
1. `npm install`
2. Deploy `ReputationPassport.sol`.
