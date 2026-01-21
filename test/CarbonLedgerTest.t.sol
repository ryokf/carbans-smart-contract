// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test, console} from "forge-std/Test.sol";
import {CarbonLedger, Record, WasteType} from "../src/CarbonLedger.sol";

contract CarbonLedgerTest is Test {
    CarbonLedger public carbonLedger;

    function setUp() public {
        carbonLedger = new CarbonLedger();
    }

    function testCreateRecord() public {
        carbonLedger.createRecord(1, WasteType.Plastic, 100, 1);

        Record memory result = carbonLedger.getRecord(0);

        console.logBytes32(result.tx_hash);
        console.log(result.timestamp);
        console.log(result.bankId);
        console.log(uint256(result.wasteType));
        console.log(result.weight_gram);
        console.log(result.co2e);
    }
}
