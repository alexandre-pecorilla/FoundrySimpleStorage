// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// Import Script from the forge standard librairy (located in the lib/ folder)
import {Script} from "forge-std/Script.sol";
import {SimpleStorage} from "../src/SimpleStorage.sol";

// We will never deploy this contract, it's just a script to deploy SimpleStorage
contract DeploySimpleStorage is Script {
    function run() external returns (SimpleStorage) {
        // vm is a cheatcode interface inherited from the Script contract
        vm.startBroadcast(); // everything between start and stopBroadcast is sent as a transaction
        SimpleStorage simpleStorage = new SimpleStorage();
        vm.stopBroadcast();
        return simpleStorage;
    }
}

// to run the script and deploy SimpleStorage we do
// Dry run:
// forge script script/DeploySimpleStorage.s.sol
// Deploy to Anvil
// forge script script/DeploySimpleStorage.s.sol --rpc-url http://127.0.0.1:8545 --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 --broadcast
