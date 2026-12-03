// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// RaifToken — Raif project ka ERC20 token (OpenZeppelin based)
// Token ka naam: "Raif Token", symbol: "RFT", 18 decimals
// Owner kisi bhi address ko mint kar sakta hai (onlyOwner).
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract RaifToken is ERC20, Ownable {
    // Constructor: ERC20 base set karta hai (name + symbol) aur owner deployer hota hai.
    constructor() ERC20("Raif Token", "RFT") Ownable(msg.sender) {}

    // Sirf owner naye tokens mint kar sakta hai. `to` = jisko mint karna hai, `amount` = kitne tokens.
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}
