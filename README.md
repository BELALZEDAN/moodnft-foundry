# NFT Collection Project

A collection of smart contracts for creating and managing NFTs on the Ethereum blockchain, featuring both Basic NFTs and dynamic Mood NFTs that can change their appearance based on owner's mood.

## 📋 Project Overview

This project contains two main NFT contracts:

- **BasicNFT**: A standard ERC-721 implementation for creating simple NFTs
- **MoodNFT**: An interactive ERC-721 NFT that allows owners to flip between happy and sad moods, changing the NFT's visual representation

## 🚀 Features

### BasicNFT
- Standard ERC-721 implementation
- Simple minting with custom token URIs
- OpenZeppelin security standards

### MoodNFT
- Dynamic SVG-based NFTs
- Mood flipping functionality (happy ↔ sad)
- On-chain metadata generation
- Base64 encoded SVG images
- Owner-only mood modification

## 📁 Project Structure

```
├── src/
│   ├── BasicNft.sol           # Basic NFT implementation
│   └── MoodNft.sol            # Dynamic mood-changing NFT
├── scripts/
│   ├── DeployBasicNft.s.sol   # Deployment script for BasicNFT
│   ├── DeployMoodNft.s.sol    # Deployment script for MoodNFT
│   └── Interactions.s.sol     # Interaction scripts for both NFTs
├── test/
│   ├── unit/                  # Unit tests for individual components
│   │   ├── BasicNftTest.t.sol
│   │   ├── MoodNftTest.t.sol
│   │   └── DeployMoodNftTest.t.sol
│   └── integration/           # Integration tests
│       ├── BasicNftTest.t.sol
│       └── MoodNftIntegrationsTest.t.sol
├── img/                       # SVG images for MoodNFT
│   ├── sadSvg.svg
│   └── happySvg.svg
└── Makefile                   # Build and deployment automation
```

## 🛠️ Installation & Setup

### Prerequisites
- [Foundry](https://getfoundry.sh/)
- [Node.js](https://nodejs.org/) (optional, for additional tooling)
- [Git](https://git-scm.com/)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/BELALZEDAN/moodnft-foundry.git
cd moodnft-foundry
```

2. Install dependencies:
```bash
make install
```

3. Build the project:
```bash
make build
```

## 🧪 Testing

### Run All Tests
```bash
make test
```

### Run Unit Tests Only
```bash
make test-unit
```

### Run Integration Tests Only
```bash
make test-integration
```

### Test Coverage
```bash
forge coverage
```

## 📝 Usage

### Local Development

1. Start a local Anvil node:
```bash
make anvil
```

2. Deploy BasicNFT locally:
```bash
make deploy
```

3. Deploy MoodNFT locally:
```bash
make deployMood
```

4. Mint a BasicNFT:
```bash
make mint
```

5. Mint a MoodNFT:
```bash
make mintMoodNft
```

6. Flip MoodNFT mood:
```bash
make flipMoodNft
```

### Testnet Deployment

Deploy to Sepolia testnet:
```bash
make deploy ARGS="--network sepolia"
make deployMood ARGS="--network sepolia"
```

## 📊 Contract Details

### BasicNFT
- **Name**: BasicNFT
- **Symbol**: BFT
- **Standard**: ERC-721
- **Features**: 
  - Simple minting with custom URIs
  - Token counter tracking
  - Standard metadata implementation

### MoodNFT
- **Name**: Mood NFT
- **Symbol**: MN
- **Standard**: ERC-721
- **Features**:
  - Dynamic SVG rendering
  - Mood flipping (happy/sad)
  - On-chain metadata generation
  - Base64 encoded images
  - Owner-only mood modification

## 🔧 Scripts

### Deployment Scripts
- `DeployBasicNft.s.sol`: Deploys BasicNFT contract
- `DeployMoodNft.s.sol`: Deploys MoodNFT with SVG image preprocessing

### Interaction Scripts
- `MintBasicNft`: Mints a new BasicNFT
- `MintMoodNft`: Mints a new MoodNFT
- `FlipMoodNft`: Flips the mood of an existing MoodNFT

## 🎨 SVG Integration

The MoodNFT contract uses SVG images that are:
1. Read from local files during deployment
2. Converted to Base64 encoding
3. Stored as data URIs in the contract
4. Dynamically rendered based on current mood

## 🔒 Security Features

- OpenZeppelin ERC-721 implementation
- Owner-only mood modification
- Safe minting practices
- Input validation
- Access control checks

## 📄 License

This project is licensed under the MIT License - see the [SPDX-License-Identifier](SPDX-License-Identifier) in each contract for details.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📞 Contact

For questions or support, please open an issue in the GitHub repository.

## 🙏 Acknowledgments

- [OpenZeppelin](https://openzeppelin.com/) for secure contract libraries
- [Foundry](https://getfoundry.sh/) for development framework
- [Chainlink](https://chain.link/) for DevOps tools

---

**Note**: This project is for educational purposes. Always audit smart contracts before deploying to mainnet.