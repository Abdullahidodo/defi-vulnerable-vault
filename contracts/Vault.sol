// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Vault {

    mapping(address => uint256) public balances;
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount);

        (bool success,) = msg.sender.call{value: amount}("");

        require(success);

        balances[msg.sender] -= amount;
    }

    function emergencyWithdraw() public {
        payable(msg.sender).transfer(address(this).balance);
    }

    function changeOwner(address newOwner) public {
        owner = newOwner;
    }

    receive() external payable {}
}
