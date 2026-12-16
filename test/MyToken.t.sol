// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {MyToken} from "../src/MyToken.sol";

contract MyTokenTest is Test {
    MyToken token;

    address user1 = address(0x1234);
    address user2 = address(0x5678);

    uint256 constant INITIAL_SUPPLY = 1_000_000 * 10 ** 18;

    function setUp() public {
        token = new MyToken();
    }

    function testName() public view {
        assertEq(token.name(), "Sharjeel Token");
    }

    function testSymbol() public view {
        assertEq(token.symbol(), "SHT");
    }

    function testDecimals() public view {
        assertEq(token.decimals(), 18);
    }

    function testTotalSupply() public view {
        assertEq(token.totalSupply(), INITIAL_SUPPLY);
    }

    function testInitialBalance() public view {
        assertEq(token.balanceOf(address(this)), INITIAL_SUPPLY);
    }

    function testTransfer() public {
        token.transfer(user1, 100 ether);

        assertEq(token.balanceOf(user1), 100 ether);
    }

    function testApprove() public {
        token.approve(user1, 500 ether);

        assertEq(token.allowance(address(this), user1), 500 ether);
    }

    function testTransferFrom() public {
        token.approve(user1, 200 ether);

        vm.prank(user1);
        token.transferFrom(address(this), user2, 200 ether);

        assertEq(token.balanceOf(user2), 200 ether);
        assertEq(token.allowance(address(this), user1), 0);
    }

    function testInsufficientBalance() public {
        vm.expectRevert();
        vm.prank(user1);
        token.transfer(user2, 100 ether);
    }

    function testTransferFromWithoutApproval() public {
        vm.expectRevert();
        vm.prank(user1);
        token.transferFrom(address(this), user2, 100 ether);
    }
}
