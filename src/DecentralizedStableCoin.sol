// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.19;

import {ERC20Burnable, ERC20} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title DecentralizedStableCoin
 * @author
 * @notice 这是一个去中心化的稳定币合约，实现了基本的ERC20功能并扩展了销毁功能
 * @dev 该稳定币只能由合约所有者铸造和销毁，1:1锚定美元
 */
contract DecentralizedStableCoin is ERC20Burnable, Ownable {
    // 错误声明
    error DecentralizedStableCoin__AmountMustBeMoreThanZero(); // 金额必须大于0
    error DecentralizedStableCoin__BurnAmountExceedsBalance(); // 销毁金额超过余额
    error DecentralizedStableCoin__NotZeroAddress(); // 不能是零地址

    // 构造函数：初始化ERC20代币名称和符号
    constructor() ERC20("DecentralizedStableCoin", "DSC") {}

    /**
     * @notice 销毁指定数量的代币
     * @param _amount 要销毁的代币数量
     * @dev 只有合约所有者可以调用此函数，且销毁数量不能超过账户余额
     */
    function burn(uint256 _amount) public override onlyOwner {
        uint256 balance = balanceOf(msg.sender);
        if (_amount <= 0) {
            revert DecentralizedStableCoin__AmountMustBeMoreThanZero();
        }
        if (balance < _amount) {
            revert DecentralizedStableCoin__BurnAmountExceedsBalance();
        }
        super.burn(_amount);
    }

    /**
     * @notice 铸造指定数量的代币到指定地址
     * @param _to 接收代币的地址
     * @param _amount 要铸造的代币数量
     * @return bool 铸造是否成功
     * @dev 只有合约所有者可以调用此函数，接收地址不能为零地址
     */
    function mint(address _to, uint256 _amount) external onlyOwner returns (bool) {
        if (_to == address(0)) {
            revert DecentralizedStableCoin__NotZeroAddress();
        }
        if (_amount <= 0) {
            revert DecentralizedStableCoin__AmountMustBeMoreThanZero();
        }
        _mint(_to, _amount);
        return true;
    }
}
