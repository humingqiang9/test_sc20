// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomContract {
    uint256 public value;
    string public name;
    address public creator;
    bool public isActive;
    
    constructor(uint256 _value, string memory _name, bool _isActive) {
        value = _value;
        name = _name;
        creator = msg.sender;
        isActive = _isActive;
    }
    
    function getValue() public view returns (uint256) {
        return value;
    }
    
    function toggleActive() public {
        require(msg.sender == creator, "Only creator can toggle active status");
        isActive = !isActive;
    }
}