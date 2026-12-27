Land Registration System Using Blockchain

A decentralized property registration and title transfer system built with **Solidity** smart contracts and **Python (`Web3.py`)** to eliminate fraudulent land records and automate buyer-seller verification.

## Tech Stack
- **Smart Contracts:** Solidity (`^0.8.0`)
- **Backend & Blockchain Integration:** Python, `Web3.py`
- **Development & Testing:** Remix IDE, Ganache Local Blockchain

## Key Features
- **Immutable Land Registration:** Property owners register land parcels with location, square footage, and valuation on-chain.
- **Authority Verification:** Role-based access control ensures only an authorized government inspector can verify property titles before sale.
- **Tamper-Proof Ownership Transfer:** Smart contract enforces verification checks before executing ownership transfers and logs every step via blockchain events.
## System Workflow

```mermaid
flowchart LR
    A[Seller Registers Land] -->|Smart Contract| B[(Ethereum Blockchain)]
    C[Government Inspector] -->|Verifies Title| B
    B -->|Checks Verification| D[Ownership Transferred to Buyer]
```

## How to Run
1. Start a local Ethereum blockchain using **Ganache** (`http://127.0.0.1:7545`).
2. Deploy `LandRegistry.sol` via **Remix IDE** and export the ABI to `LandRegistry_abi.json`.
3. Install Python dependencies:
   ```bash
   pip install -r requirements.txt
   ```
4. Update `CONTRACT_ADDRESS` in `interact.py` and run:
   ```bash
   python interact.py
   ```
