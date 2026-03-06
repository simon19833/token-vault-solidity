// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {
    function transfer(address to, uint256 value) external returns (bool);
    function transferFrom(address from, address to, uint256 value) external returns (bool);
    function balanceOf(address user) external view returns (uint256);
}

contract TokenVault {
    IERC20 public immutable token;
    address public owner;
    bool public paused;

    event Deposit(address indexed from, uint256 amount);
    event Withdraw(address indexed to, uint256 amount);
    event Paused();
    event Unpaused();

    modifier onlyOwner() {
        require(msg.sender == owner, "NOT_OWNER");
        _;
    }

    modifier whenNotPaused() {
        require(!paused, "PAUSED");
        _;
    }

    constructor(address tokenAddress) {
        require(tokenAddress != address(0), "ZERO_TOKEN");
        token = IERC20(tokenAddress);
        owner = msg.sender;
    }

    function pause() external onlyOwner { paused = true; emit Paused(); }
    function unpause() external onlyOwner { paused = false; emit Unpaused(); }

    function deposit(uint256 amount) external whenNotPaused {
        require(amount > 0, "AMOUNT_ZERO");
        bool ok = token.transferFrom(msg.sender, address(this), amount);
        require(ok, "TRANSFER_FROM_FAIL");
        emit Deposit(msg.sender, amount);
    }

    function withdraw(address to, uint256 amount) external onlyOwner whenNotPaused {
        require(to != address(0), "ZERO_TO");
        require(amount > 0, "AMOUNT_ZERO");
        bool ok = token.transfer(to, amount);
        require(ok, "TRANSFER_FAIL");
        emit Withdraw(to, amount);
    }

    function vaultBalance() external view returns (uint256) {
        return token.balanceOf(address(this));
    }
}
