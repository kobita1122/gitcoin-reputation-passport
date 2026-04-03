// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title ReputationPassport
 * @dev Aggregates trust signals to prevent Sybil attacks.
 */
contract ReputationPassport is Ownable {
    struct Stamp {
        bool active;
        uint256 weight;
        uint256 verifiedAt;
    }

    // Provider ID (e.g., keccak256("github")) => (User => Stamp)
    mapping(bytes32 => mapping(address => Stamp)) public userStamps;
    mapping(bytes32 => uint256) public providerWeights;

    event StampAdded(address indexed user, bytes32 indexed provider);
    event WeightUpdated(bytes32 indexed provider, uint256 weight);

    constructor() Ownable(msg.sender) {}

    function setProviderWeight(bytes32 _provider, uint256 _weight) external onlyOwner {
        providerWeights[_provider] = _weight;
        emit WeightUpdated(_provider, _weight);
    }

    /**
     * @dev Records a verification. In production, this would require a signature 
     * from a trusted "Issuer" or a ZK-proof.
     */
    function issueStamp(address _user, bytes32 _provider) external onlyOwner {
        userStamps[_provider][_user] = Stamp({
            active: true,
            weight: providerWeights[_provider],
            verifiedAt: block.timestamp
        });
        emit StampAdded(_user, _provider);
    }

    /**
     * @dev Returns the total aggregated trust score for a user.
     */
    function getScore(address _user, bytes32[] calldata _providers) external view returns (uint256) {
        uint256 totalScore = 0;
        for (uint256 i = 0; i < _providers.length; i++) {
            Stamp memory s = userStamps[_providers[i]][_user];
            if (s.active && (block.timestamp - s.verifiedAt < 365 days)) {
                totalScore += providerWeights[_providers[i]];
            }
        }
        return totalScore;
    }
}
