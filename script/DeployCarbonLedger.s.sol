// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Script} from "forge-std/Script.sol";
import {CarbonLedger} from "../src/CarbonLedger.sol";

contract DeployCarbonLedger is Script {
    function run() public returns (CarbonLedger) {
        uint256 deployer = vm.envOr(
            "ANVIL_PRIVATE_KEY",
            uint256(
                0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80
            )
        );

        vm.startBroadcast(deployer);

        CarbonLedger carbonLedger = new CarbonLedger();

        vm.stopBroadcast();

        return carbonLedger;
    }
}
