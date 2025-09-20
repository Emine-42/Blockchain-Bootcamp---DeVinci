// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract SimpleStorage {
    uint256 myFavoriteNumber;
    //string text;
    //uint64 entier;
    //uint64[] array;
    //bytes data;
    //bool bolleen;
    //address addr;
    struct Person{
        uint256 favoriteNumber;
        string name;
    }

    mapping(string => uint256) public nameToFavoriteNumber;

    function store (uint256 _myFavoriteNumber) public {
        myFavoriteNumber = _myFavoriteNumber;
    }

    function getMyFavoriteNumber () public view returns(uint256) {
        return myFavoriteNumber;
    }

    function addFavoriteNumberToPerson (string memory _name, uint256 _favoriteNumber) public {
        Person(_favoriteNumber,_name);
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}