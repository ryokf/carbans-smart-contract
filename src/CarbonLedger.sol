// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

enum WasteType {
    Paper,
    Plastic,
    Glass,
    Metal,
    Organic
}

struct Record {
    bytes32 tx_hash;
    uint256 timestamp;
    uint256 bankId;
    WasteType wasteType;
    uint256 weight_gram;
    uint256 co2e;
}

contract CarbonLedger {
    Record[] public records;

    function createRecord(
        uint256 bankId,
        WasteType wasteType,
        uint256 weight_gram,
        uint256 co2e
    ) public {
        Record memory newRecord = Record({
            tx_hash: keccak256(abi.encodePacked(records.length + 1)),
            timestamp: block.timestamp,
            bankId: bankId,
            wasteType: wasteType,
            weight_gram: weight_gram,
            co2e: co2e
        });
        records.push(newRecord);
    }

    function getRecord(uint256 index) public view returns (Record memory) {
        return records[index];
    }
}
