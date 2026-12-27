import json
from web3 import Web3

# Connect to local Ethereum node (e.g., Ganache)
w3 = Web3(Web3.HTTPProvider("http://127.0.0.1:7545"))
assert w3.is_connected(), "Failed to connect to local blockchain node"

# Load compiled contract ABI and deployed address
CONTRACT_ADDRESS = "0xYourDeployedContractAddressHere"
with open("LandRegistry_abi.json", "r") as file:
    CONTRACT_ABI = json.load(file)

contract = w3.eth.contract(address=CONTRACT_ADDRESS, abi=CONTRACT_ABI)

inspector = w3.eth.accounts[0]
seller = w3.eth.accounts[1]
buyer = w3.eth.accounts[2]

def register_and_transfer():
    # 1. Seller registers land parcel
    tx1 = contract.functions.registerLand("Plot 42, Gachibowli, Hyderabad", 2400, 5000000).transact({"from": seller})
    w3.eth.wait_for_transaction_receipt(tx1)
    print("Land registered by seller:", seller)

    # 2. Government inspector verifies land record
    tx2 = contract.functions.verifyLand(1).transact({"from": inspector})
    w3.eth.wait_for_transaction_receipt(tx2)
    print("Land ID 1 verified by inspector:", inspector)

    # 3. Seller transfers ownership to buyer
    tx3 = contract.functions.transferOwnership(1, buyer).transact({"from": seller})
    w3.eth.wait_for_transaction_receipt(tx3)
    updated_land = contract.functions.lands(1).call()
    print("Ownership transferred! New owner:", updated_land[4])

if __name__ == "__main__":
    register_and_transfer()




