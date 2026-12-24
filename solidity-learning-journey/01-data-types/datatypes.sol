// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract mycontract{

enum level{
    Beginner,
    Intermediate,
    Advanced
    }

    struct Student{
    string  name;
    uint256 age;
    bool Fees;
    //address wallet;
    bytes ID;
    string[5] courses;
    uint256[5] grades;
    level studentLevel;
    }

mapping(address => Student) public StudentsData;

Student student1 = Student("hesham", 22, true, hex"1234567890", ["math", "secondLang", "physics", "chemistry", "biology"], [uint256(95), 97, 88, 92, 99], level.Advanced);
Student student2 = Student("ali", 20, true, hex"1122334455", ["math", "secondLang", "physics", "chemistry", "biology"], [uint256(90), 95, 80, 90, 98], level.Intermediate);

function allData(address heshamWallet, address aliWallet) public  {
    StudentsData[heshamWallet] = student1;
    StudentsData[aliWallet] = student2;
}

}