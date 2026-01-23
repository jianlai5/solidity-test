pragma solidity ^0.8.26;

contract TypeTest{
    //bool值练习
    bool public _bool = true;
    bool public _bool1 = !_bool;
    bool public _bool2 = _bool && _bool1;
    bool public _bool3 = _bool || _bool1;
    bool public _bool4 = _bool == _bool1;
    bool public _bool5 = _bool != _bool1;

    //整型练习
    int public _int = -100;
    uint public _uint = 100;
    uint256 public _number = 234234234;

    //运算符
    uint256 public _number1 = _number + 1;
    uint256 public _number2 = 2**2;
    uint256 public _number3 = 2 % 2;
    bool public _numberBool = _number2 > _number3;

    //地址类型
    address public _address = 0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2;
    address payable public _address2 = payable(_address);
    uint256 public _balance = _address2.balance;

    //定长数组
    bytes32 public _byte32 = "hello world";
    bytes1 public _byte1 = _byte32[0];

    // 创建enum变量 action
    ActionSet action = ActionSet.Sell;
// enum可以和uint显式的转换
    function enumToUint() external view returns(uint){
        return uint(action);
    }

}

// 用enum将uint 0， 1， 2表示为Buy, Hold, Sell
    enum ActionSet {
        Buy, Hold, Sell
    }

