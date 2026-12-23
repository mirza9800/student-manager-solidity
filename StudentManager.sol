// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentManager {

    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    mapping(uint => Student) private students;
    mapping(uint => bool) private exists;

    event StudentAdded(uint id, string name, uint age, string department);
    event StudentUpdated(uint id, string name, uint age, string department);

    modifier studentExists(uint _id) {
        require(exists[_id], "Student does not exist");
        _;
    }

    // Add a new student
    function addStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {
        require(!exists[_id], "Student already exists");

        students[_id] = Student(_id, _name, _age, _department);
        exists[_id] = true;

        emit StudentAdded(_id, _name, _age, _department);
    }

    // Update an existing student
    function updateStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public studentExists(_id) {
        students[_id].name = _name;
        students[_id].age = _age;
        students[_id].department = _department;

        emit StudentUpdated(_id, _name, _age, _department);
    }

    // Retrieve a student's data
    function getStudent(uint _id)
        public
        view
        studentExists(_id)
        returns (uint, string memory, uint, string memory)
    {
        Student memory s = students[_id];
        return (s.id, s.name, s.age, s.department);
    }
}