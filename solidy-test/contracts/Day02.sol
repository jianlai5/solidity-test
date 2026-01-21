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
    uint256 public _uint256 = 234234234;

}