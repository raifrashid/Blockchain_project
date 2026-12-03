// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Receiver — CallDemo se call() ke through interact hone wala contract.
// State variables number aur message CallDemo ke call() se set hote hain.
contract Receiver {
    uint256 public number;
    string public message;

    // number set karo
    function setNumber(uint256 _number) public {
        number = _number;
    }

    // message set karo
    function setMessage(string memory _message) public {
        message = _message;
    }

    // ETH receive karne ke liye
    receive() external payable {}
}
