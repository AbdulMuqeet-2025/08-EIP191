// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {EIP191} from "../src/EIP191.sol";

contract DeployEIP191 is Script {
    function run() external returns (EIP191) {
        vm.startBroadcast();

        EIP191 eip191 = new EIP191();

        vm.stopBroadcast();

        return eip191;
    }
}
