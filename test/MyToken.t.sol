// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {MyToken} from "../src/MyToken.sol";

/// @notice MyToken için temel mutlu/yasaklı durum testleri
/// @dev Foundry'nin Test yardımcıları (vm, assertEq) kullanılır
contract MyTokenTest is Test {
    MyToken public token;
    address public owner = address(0x1);
    address public user = address(0x2);

    uint256 constant INITIAL_SUPPLY = 100_000_000 * 10**18;

    function setUp() public {
        // Her testten önce sabit bir owner ile kontratı deploy et
        vm.prank(owner);
        token = new MyToken("Test Token", "TEST", INITIAL_SUPPLY, owner);
    }

    function testInitialState() public {
        // İsim/sembol/toplam arz ve owner bakiyesini doğrula
        assertEq(token.name(), "Test Token");
        assertEq(token.symbol(), "TEST");
        assertEq(token.totalSupply(), INITIAL_SUPPLY);
        assertEq(token.balanceOf(owner), INITIAL_SUPPLY);
    }

    function testMinting() public {
        uint256 mintAmount = 1000 * 10**18;
        // Sadece owner mint edebilir
        vm.prank(owner);
        token.mint(user, mintAmount);
        assertEq(token.balanceOf(user), mintAmount);
        assertEq(token.totalSupply(), INITIAL_SUPPLY + mintAmount);
    }

    function testBurning() public {
        uint256 burnAmount = 1000 * 10**18;
        // Owner kendi bakiyesinden yakar
        vm.prank(owner);
        token.burn(burnAmount);
        assertEq(token.balanceOf(owner), INITIAL_SUPPLY - burnAmount);
        assertEq(token.totalSupply(), INITIAL_SUPPLY - burnAmount);
    }

    function test_RevertWhen_MintExceedsMaxSupply() public {
        // MAX_SUPPLY'ı aşan mint denemesi spesifik revert mesajıyla başarısız olmalı
        uint256 excessiveAmount = token.MAX_SUPPLY() + 1;
        vm.prank(owner);
        vm.expectRevert(bytes("Minting would exceed max supply"));
        token.mint(user, excessiveAmount);
    }

    function test_RevertWhen_UnauthorizedMinting() public {
        // Owner olmayanın mint denemesi revert etmeli (Ownable koruması)
        vm.prank(user);
        vm.expectRevert();
        token.mint(user, 1000 * 10**18);
    }
}
