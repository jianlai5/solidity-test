// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.26;

/**
 * 函数练习
 */
contract Day03 {
    uint256 public number = 100;

    //pure with view 区别
    function add() external {
        number = number + 1;
    }

    function addPure(int8 _num) external  pure returns(uint256 new_number){
        new_number = number + _num;
    }

    function addView() external view returns(uint256 new_number){
        new_number = number + 1;
    }

    //internal with external 区别
    function minus() internal {
        number = number - 10;
    }

    function minusCall() external {
        minus();
    }

    //payable: 递钱，能给合约支付eth的函数
    function minusPayable() external payable returns(uint256 balance){
        minus();
        balance = address(this).balance;
    }
}
