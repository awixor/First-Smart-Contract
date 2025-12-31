// SPDX-License-Identifier: MIT

pragma solidity 0.8.33;

contract SimpleStorage {
    uint256 public myFavNumber;

    struct Person {
        uint256 favNumber;
        string name;
    }

    Person[] public listOfPeople;

    mapping(string => uint256) public nameToFavNumber;

    function store(uint256 _number) public {
        myFavNumber = _number;
    }

    function retrieve() public view returns (uint256) {
        return myFavNumber;
    }

    function addPerson(string memory _name, uint256 _favNumber) public {
        listOfPeople.push(Person(_favNumber, _name));
        nameToFavNumber[_name] = _favNumber;
    }
}
