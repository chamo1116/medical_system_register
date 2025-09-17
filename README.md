# Medical System Register

A decentralized medical record management system built on Ethereum blockchain using Solidity smart contracts. This system allows for secure storage and retrieval of patient medical records with proper validation and access controls.

## Features

### Core Functionality

1. **Create a Doctor** - Register doctors in the system
2. **Create a Patient** - Register patients in the system
3. **Create a Patient Record** - Add medical records for patients
4. **Get All Records of a Patient** - Retrieve complete medical history

### Key Features

- **Decentralized Storage**: Medical records are stored on the blockchain ensuring immutability and transparency
- **Validation System**: Built-in checks to prevent duplicate doctor/patient registrations
- **Event Logging**: Comprehensive event system for tracking all operations
- **Address-based Access**: Uses Ethereum addresses for unique identification

## Smart Contract Details

### Contract: `MedicalRegister`

**Solidity Version**: 0.8.24  
**License**: LGPL-3.0-only

### Data Structures

```solidity
struct Record {
    string cid;           // IPFS content identifier
    string fileName;      // Name of the medical file
    address patiendId;    // Patient's Ethereum address
    address doctorId;     // Doctor's Ethereum address
}

struct Patient {
    address id;           // Patient's unique address
    Record[] records;     // Array of patient's medical records
}

struct Doctor {
    address id;           // Doctor's unique address
}
```

### Functions

#### `addDoctor()`

- **Purpose**: Register a new doctor in the system
- **Access**: Public
- **Validation**: Prevents duplicate doctor registration
- **Event**: Emits `AddedDoctor` event

#### `addPatient(address _patientId)`

- **Purpose**: Register a new patient in the system
- **Parameters**:
  - `_patientId`: Ethereum address of the patient
- **Access**: Public
- **Validation**: Prevents duplicate patient registration
- **Event**: Emits `AddedPatient` event

#### `addRecord(string _cid, string _fileName, address _patientId)`

- **Purpose**: Add a medical record for a patient
- **Parameters**:
  - `_cid`: IPFS content identifier for the medical file
  - `_fileName`: Name of the medical file
  - `_patientId`: Address of the patient
- **Access**: Public
- **Event**: Emits `RecordAdded` event

#### `getRecords(address _patientId)`

- **Purpose**: Retrieve all medical records for a specific patient
- **Parameters**:
  - `_patientId`: Address of the patient
- **Returns**: Array of `Record` structs
- **Access**: Public view function

### Events

- `AddedDoctor(address doctorId)` - Emitted when a doctor is registered
- `AddedPatient(address patientId)` - Emitted when a patient is registered
- `RecordAdded(string cid, address patientId, address doctorId)` - Emitted when a record is added

## Testing

This contract has been tested and verified on **Remix IDE**, ensuring:

- All functions work as expected
- Validation mechanisms prevent duplicate registrations
- Events are properly emitted
- Gas optimization is maintained

## Future Enhancements

### Planned Features

1. **Role-based Access Control**:

   - Only registered doctors will be able to create patient records
   - Implement different access levels for different types of medical staff
   - Add patient consent mechanisms for record access

2. **Enhanced Security**:

   - Implement encryption for sensitive medical data
   - Add multi-signature requirements for critical operations
   - Implement time-based access controls

3. **Additional Functionality**:

   - Patient consent management
   - Record sharing between authorized parties
   - Audit trail for all medical record access
   - Integration with external medical systems

4. **Governance Features**:
   - Admin controls for system management
   - Emergency access protocols
   - Data retention policies

## Getting Started

### Prerequisites

- Ethereum wallet (MetaMask recommended)
- Access to an Ethereum network (testnet or mainnet)
- Remix IDE or compatible development environment

### Deployment

1. Compile the contract in Remix IDE
2. Deploy to your chosen Ethereum network
3. Interact with the contract using the deployed address

### Usage Example

```javascript
// Add a doctor
await medicalRegister.addDoctor();

// Add a patient
await medicalRegister.addPatient(patientAddress);

// Add a medical record
await medicalRegister.addRecord(
  "QmYourIPFSHash",
  "medical_report.pdf",
  patientAddress
);

// Get all records for a patient
const records = await medicalRegister.getRecords(patientAddress);
```

## Security Considerations

- All data is stored on the blockchain and is publicly readable
- Consider implementing additional encryption for sensitive data
- Ensure proper key management for wallet addresses
- Regular security audits recommended for production use

## License

This project is licensed under the LGPL-3.0-only license.
