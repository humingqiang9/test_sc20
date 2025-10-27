// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义事件
    event LogEvent(string message, uint256 indexed id, address sender);
    event DataUpdated(uint256 indexed oldData, uint256 indexed newData, address indexed updater);
    event PaymentReceived(address indexed from, uint256 amount, string note);

    uint256 public data;
    mapping(address => uint256) public payments;

    constructor() {
        data = 0;
    }

    // 触发LogEvent事件
    function logMessage(string memory _message, uint256 _id) public {
        emit LogEvent(_message, _id, msg.sender);
    }

    // 触发DataUpdated事件
    function updateData(uint256 _newData) public {
        uint256 oldData = data;
        data = _newData;
        
        emit DataUpdated(oldData, _newData, msg.sender);
    }

    // 触发PaymentReceived事件
    function receivePayment(string memory _note) public payable {
        require(msg.value > 0, "Payment must be greater than 0");
        
        payments[msg.sender] += msg.value;
        
        emit PaymentReceived(msg.sender, msg.value, _note);
    }

    function getData() public view returns (uint256) {
        return data;
    }
}