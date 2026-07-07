// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

struct Record{
    uint record_id;
    uint age;
    string patient_name;
    string diagnosis;
    string treatment;
    uint timestamp;
}
contract HealthCareSystem{
    address public owner;
    mapping(uint => Record[]) public allRecords;
    mapping (address => bool) public authorizePerson;

    constructor(){
        owner = msg.sender; 
    }

    function addPatientRecord(
        uint patient_id,
        uint age,
        string memory patient_name,
        string memory diagnosis,
        string memory treatment
    ) public onlyOwner {
        uint recordId = allRecords[patient_id]. length+1;
        Record memory obj = Record(
            recordId, age , patient_name , diagnosis , treatment , block.timestamp
        );

        allRecords[patient_id] .push(obj);
    }

    function fetchAllPatientRecords( uint patient_id)
     public onlyOwner onlyAuthorized view returns(Record[] memory)  {
        return allRecords[patient_id];
    }

    function authorizeByOwner( address user )
     public onlyOwner {
        authorizePerson[user] = true;
    }

    function getOwner()public view returns (address ){
        return owner;
    }

    modifier onlyOwner(){
        require(owner == msg.sender, "only owner can do this thing");_;
    }

    modifier onlyAuthorized(){
        require(authorizePerson [msg.sender], "you cannot access");_;
    }
}