// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Student registry:
// - stores school name and open/closed status
// - adds students to an array
// - stores each student's grade by address
// - returns total number of students

contract StudentRegistry{

string public schoolName;
bool public isOpen;

mapping (address => uint256) public grades;

struct Student{
    uint id;
    uint age;
    string name;
}

Student[] students;

constructor() {
    schoolName = "high school";
    isOpen = true;
}

function toggleSchoolStatus() public {
    isOpen = !isOpen;
}

function addStudent(uint id, string memory name, uint age) public {
    Student memory newstudent;
    newstudent.id = id;
    newstudent.name = name;
    newstudent.age = age;
    students.push(newstudent);
}

function setGrade(address student, uint256 grade) public {
    grades[student] = grade;
}

function getStudentCount() public view returns (uint) {
    return students.length;
}

}