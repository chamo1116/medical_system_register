// license
// SPDX-License-Identifier: LGPL-3.0-only

// version
pragma solidity 0.8.24;

// contract
contract MedicalRegister {
    struct Record {
        string cid;
        string fileName;
        address patiendId;
        address doctorId;
    }

    struct Patient {
        address id;
        Record[] records;
    }

    struct Doctor {
        address id;
    }

    mapping (address => Patient) public patients;
    mapping (address => Doctor) public doctors;


    //Modifiers
    modifier checkExistsDoctor() {
        if (doctors[msg.sender].id == msg.sender) revert();
        _;
    }

    modifier checkExistsPatient(address _patientId) {
        if (patients[_patientId].id == _patientId) revert();
        _;
    }

    //Events
    event AddedDoctor(address doctorId);
    event AddedPatient(address patientId);
    event RecordAdded(string cid, address patientId, address doctorId);

    //External Functions
    function addDoctor() public checkExistsDoctor {
        doctors[msg.sender].id = msg.sender;

        emit AddedDoctor(msg.sender);
    }

    function addPatient(address _patientId) public checkExistsPatient(_patientId){
        patients[_patientId].id = _patientId;
        
        emit AddedPatient(_patientId);
    }

    function addRecord(string memory _cid, string memory _fileName, 
                        address _patientId) public {
                            Record memory record = Record(_cid, _fileName, _patientId, msg.sender);
                            patients[_patientId].records.push(record);

                            emit RecordAdded(_cid, _patientId, msg.sender);
                        }
    
    function getRecords(address _patientId) public view returns (Record[] memory) {
        return patients[_patientId].records;
    }

    //Internal Functions
}