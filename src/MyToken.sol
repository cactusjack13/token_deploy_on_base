// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @title MyToken
/// @notice Basit, tavan arzlı (capped) ERC-20 token. Sahip (owner) mint edebilir, herkes kendi bakiyesini yakabilir.
/// @dev OpenZeppelin'in ERC20 ve Ownable implementasyonlarını kullanır; Base ağında deploy için uygundur.
contract MyToken is ERC20, Ownable {
    /// @notice Toplam arzın ulaşabileceği maksimum değer (1 milyar token, 18 ondalık)
    uint256 public constant MAX_SUPPLY = 1_000_000_000 * 10**18;

    /// @param name_ Token adı (ör. "My Token")
    /// @param symbol_ Token sembolü (ör. "MTK")
    /// @param initialSupply_ Başlangıçta basılacak toplam miktar (wei cinsinden, 18 ondalık)
    /// @param initialOwner_ Başlangıç bakiyesinin aktarılacağı ve kontrat sahibi olacak adres
    /// @dev Başlangıç arzı MAX_SUPPLY'ı geçemez.
    constructor(string memory name_, string memory symbol_, uint256 initialSupply_, address initialOwner_) ERC20(name_, symbol_) Ownable(initialOwner_) {
        require(initialSupply_ <= MAX_SUPPLY, "Initial supply exceeds max supply");
        _mint(initialOwner_, initialSupply_);
    }

    /// @notice Yeni token basar (sadece kontrat sahibi)
    /// @param to Basılacak tokenların gönderileceği adres
    /// @param amount Basılacak miktar (wei cinsinden)
    /// @dev Toplam arz, MAX_SUPPLY'ı aşamaz.
    function mint(address to, uint256 amount) external onlyOwner {
        require(totalSupply() + amount <= MAX_SUPPLY, "Minting would exceed max supply");
        _mint(to, amount);
    }

    /// @notice Çağıran adresin bakiyesinden token yakar
    /// @param amount Yakılacak miktar (wei cinsinden)
    function burn(uint256 amount) external {
        _burn(msg.sender, amount);
    }
}
