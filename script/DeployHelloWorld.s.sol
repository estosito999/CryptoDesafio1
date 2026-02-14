// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Script.sol";
import "../src/HelloWorld.sol";

contract DeployHelloWorld is Script {
    function run() external returns (HelloWorld deployed) {
        vm.startBroadcast();
        deployed = new HelloWorld();
        vm.stopBroadcast();
    }
}
