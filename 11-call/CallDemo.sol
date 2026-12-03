// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// CallDemo — low-level call() ka demo.
// call() se aik contract doosre contract ko bulata hai — ETH bhej sakta hai
// aur uske functions chala sakta hai. Doosre contract ka code chalta hai,
// uski storage badalti hai.
contract CallDemo {
    // ETH bhejo ek address ko (wallet ya contract dono)
    function sendEth(address payable to) public payable returns (bool) {
        (bool success, ) = to.call{value: msg.value}("");
        require(success, "ETH send fail");
        return success;
    }

    // Receiver contract ke setNumber(uint256) function ko call karo
    function callSetNumber(address receiver, uint256 _number) public returns (bool) {
        bytes memory data = abi.encodeWithSignature("setNumber(uint256)", _number);
        (bool success, ) = receiver.call(data);
        require(success, "call fail");
        return success;
    }

    // Receiver contract ke setMessage(string) function ko call karo
    function callSetMessage(address receiver, string memory _message) public returns (bool) {
        bytes memory data = abi.encodeWithSignature("setMessage(string)", _message);
        (bool success, ) = receiver.call(data);
        require(success, "call fail");
        return success;
    }
}
