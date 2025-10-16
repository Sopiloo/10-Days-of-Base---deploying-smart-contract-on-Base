// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Greeting {
    string private greeting;
    address public owner;

    event GreetingChanged(address indexed setter, string oldGreeting, string newGreeting);

    constructor(string memory _greeting) {
        owner = msg.sender;
        greeting = _greeting;
    }

    function greet() public view returns (string memory) {
        return greeting;
    }

    function setGreeting(string calldata _greeting) public onlyOwner {
        string memory old = greeting;
        greeting = _greeting;
        emit GreetingChanged(msg.sender, old, _greeting);
    }

    modifier onlyOwner() {
        _onlyOwner();
        _;
    }

    function _onlyOwner() internal view {
        require(msg.sender == owner, "Greeting: caller is not the owner");
    }

    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "Greeting: new owner is the zero address");
        owner = newOwner;
    }
}