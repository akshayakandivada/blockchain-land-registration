// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract LandRegistry {
    struct Land {
        uint256 id;
        string location;
        uint256 areaSqFt;
        uint256 price;
        address owner;
        bool isVerified;
    }

    address public governmentInspector;
    uint256 public landCount;
    mapping(uint256 => Land) public lands;

    event LandRegistered(uint256 indexed landId, string location, address indexed owner);
    event LandVerified(uint256 indexed landId, address indexed inspector);
    event OwnershipTransferred(uint256 indexed landId, address indexed previousOwner, address indexed newOwner);

    modifier onlyInspector() {
        require(msg.sender == governmentInspector, "Only authorized inspector can perform this action");
        _;
    }

    constructor() {
        governmentInspector = msg.sender;
    }

    function registerLand(string memory _location, uint256 _areaSqFt, uint256 _price) public {
        landCount++;
        lands[landCount] = Land(landCount, _location, _areaSqFt, _price, msg.sender, false);
        emit LandRegistered(landCount, _location, msg.sender);
    }

    function verifyLand(uint256 _landId) public onlyInspector {
        require(_landId > 0 && _landId <= landCount, "Invalid land ID");
        lands[_landId].isVerified = true;
        emit LandVerified(_landId, msg.sender);
    }

    function transferOwnership(uint256 _landId, address _newOwner) public {
        Land storage land = lands[_landId];
        require(msg.sender == land.owner, "Only current owner can transfer ownership");
        require(land.isVerified, "Land must be verified before transfer");
        require(_newOwner != address(0), "Invalid buyer address");

        address previousOwner = land.owner;
        land.owner = _newOwner;
        emit OwnershipTransferred(_landId, previousOwner, _newOwner);
    }
}
n
