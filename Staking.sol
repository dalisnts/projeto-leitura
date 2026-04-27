// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract ReadingStaking is ReentrancyGuard, Ownable {
    IERC20 public rewardsToken;

    mapping(address => uint256) public stakedAmount;
    AggregatorV3Interface internal priceFeed;   

    constructor(address _tokenAddress, address _initialOwner) Ownable(_initialOwner) {
    rewardsToken = IERC20(_tokenAddress);
    // Este é o endereço oficial do Oráculo ETH/USD na Sepolia
    priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
}

    // O usuário deposita tokens para começar o desafio de leitura
    function stake(uint256 _amount) external nonReentrant {
        require(_amount > 0, "Quantidade precisa ser maior que zero");
        rewardsToken.transferFrom(msg.sender, address(this), _amount);
        stakedAmount[msg.sender] += _amount;
    }

    // Libera a recompensa (será chamada após validar a leitura)
    function claimReward(address _reader, uint256 _reward) external onlyOwner nonReentrant {
        rewardsToken.transfer(_reader, _reward);
    }
    function getLatestPrice() public view returns (int) {
    ( , int price, , , ) = priceFeed.latestRoundData();
    return price;
}
}
