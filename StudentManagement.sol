// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentManagement {

    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    mapping(uint => Student) private students;
    mapping(uint => bool) private exists;

    // Add a new student
    function addStudent(uint _id, string memory _name, uint _age, string memory _department) public {
        require(!exists[_id], "Student already exists");
        students[_id] = Student(_id, _name, _age, _department);
        exists[_id] = true;
    }

    // Update an existing student
    function updateStudent(uint _id, string memory _name, uint _age, string memory _department) public {
        require(exists[_id], "Student does not exist");
        students[_id] = Student(_id, _name, _age, _department);
    }

    // Get the details of an existing student
    function getStudent(uint _id) public view returns (Student memory) {
        require(exists[_id], "Student does not exist");
        return students[_id];
    }
}
