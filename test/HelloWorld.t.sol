// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/HelloWorld.sol";

contract HelloWorldTest is Test {
    HelloWorld hello;

    function setUp() public {
        hello = new HelloWorld();
    }

    function test_DefaultGreeting() public {
        assertEq(hello.greet(), "Hello, World!");
    }

    function test_SetGreeting() public {
        hello.setGreeting("Hola Foundry");
        assertEq(hello.greet(), "Hola Foundry");
    }
}