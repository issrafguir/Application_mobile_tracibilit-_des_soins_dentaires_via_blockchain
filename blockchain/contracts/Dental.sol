// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Dental {
    struct Appointment {
        uint256 id;
        address patient;
        uint256 date;
        bool accepted;
    }
    mapping(address => bool) public registeredUsers;

    function registerUser() external {
        require(!registeredUsers[msg.sender], "User already registered");
        registeredUsers[msg.sender] = true;
    }
    mapping(uint256 => Appointment) public appointments;
    uint256 public nextId = 1;

    function requestAppointment(uint256 date) external {
        appointments[nextId] = Appointment(nextId, msg.sender, date, false);
        nextId++;
    }

    function acceptAppointment(uint256 id) external {
        appointments[id].accepted = true;
    }
}
