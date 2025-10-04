// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script, console} from "forge-std/Script.sol";
import {MyToken} from "../src/MyToken.sol";

/// @notice Foundry script'i: .env'den yapılandırmayı okuyup token'ı deploy eder.
/// @dev PRIVATE_KEY çevre değişkeni zorunludur. TOKEN_NAME/SYMBOL/SUPPLY opsiyoneldir.
contract DeployToken is Script {
    function run() external {
        // .env -> PRIVATE_KEY (uint) yüklenir ve deployer adresi hesaplanır
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployerAddress = vm.addr(deployerPrivateKey);

        // İsim/sembol/başlangıç arzı .env ile override edilebilir; yoksa varsayılanlar kullanılır
        string memory name = vm.envOr("TOKEN_NAME", string(abi.encodePacked("My Token")));
        string memory symbol = vm.envOr("TOKEN_SYMBOL", string(abi.encodePacked("MTK")));
        uint256 initialSupply = vm.envOr("INITIAL_SUPPLY", uint256(100_000_000 * 10**18));

        // İşlemleri zincire yayınlamaya başla
        vm.startBroadcast(deployerPrivateKey);
        // Token kontratını oluştur ve deployer'ı owner yap
        MyToken token = new MyToken(name, symbol, initialSupply, deployerAddress);
        // Yayınlamayı durdur
        vm.stopBroadcast();

        // Kullanışlı log'lar: adres, ad, sembol, arz ve deployer bakiyesi
        console.log("Token deployed to:", address(token));
        console.log("Token name:", token.name());
        console.log("Token symbol:", token.symbol());
        console.log("Initial supply:", token.totalSupply());
        console.log("Deployer balance:", token.balanceOf(deployerAddress));
    }
}
