// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract YieldVault {
    mapping(address => uint256) public deposits;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    function deposit() external payable {
        require(msg.value > 0, "Amount must be greater than zero");

        deposits[msg.sender] += msg.value;

        emit Deposited(msg.sender, msg.value);
    }

    function withdraw(uint256 amount) external {
        require(
            deposits[msg.sender] >= amount,
            "Insufficient balance"
        );

        deposits[msg.sender] -= amount;

        payable(msg.sender).transfer(amount);

        emit Withdrawn(msg.sender, amount);
    }

    function getBalance(
        address user
    ) external view returns (uint256) {
        return deposits[user];
    }
}
