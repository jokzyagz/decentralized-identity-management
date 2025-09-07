# Smart Contract API Documentation

## Overview

This document provides detailed API documentation for the Decentralized Identity Management smart contracts deployed on the Stacks blockchain.

## Identity Registry Contract (`identity-registry.clar`)

### Core Functions

#### `create-identity`
Creates a new decentralized identity on the blockchain.

**Parameters:**
- `did` (string-ascii 128): Unique decentralized identifier
- `name` (string-utf8 100): Display name for the identity

**Returns:**
- `ok did` on success
- Error code on failure

**Usage:**
```clarity
(contract-call? .identity-registry create-identity "did:stacks:alice-123" u"Alice Smith")
```

#### `get-identity`
Retrieves identity information by DID.

**Parameters:**
- `did` (string-ascii 128): The decentralized identifier to query

**Returns:**
- Identity data tuple or `none` if not found

**Usage:**
```clarity
(contract-call? .identity-registry get-identity "did:stacks:alice-123")
```

### Advanced Features

- **Credential Management**: Issue and verify digital credentials
- **Privacy Controls**: Granular privacy settings for identity fields
- **Verification System**: Multi-level identity verification
- **Recovery Mechanisms**: Secure identity recovery processes

## Access Control Contract (`access-control.clar`)

### Core Functions

#### `grant-permission`
Grants specific permissions to an identity for a resource.

**Parameters:**
- `identity` (principal): The principal to grant permission to
- `resource-id` (string-ascii 128): Resource identifier
- `permission-type` (uint): Type of permission (0=read, 1=write, etc.)

**Returns:**
- `ok true` on success
- Error code on failure

**Usage:**
```clarity
(contract-call? .access-control grant-permission 'SP123... "resource-123" u0)
```

#### `get-permission`
Retrieves permission details by ID.

**Parameters:**
- `permission-id` (uint): Permission identifier

**Returns:**
- Permission data tuple or `none` if not found

**Usage:**
```clarity
(contract-call? .access-control get-permission u1)
```

### Advanced Features

- **Role-Based Access Control**: Create and assign roles with specific permissions
- **Permission Delegation**: Delegate permissions to other identities
- **Resource Management**: Register and manage protected resources
- **Audit Trail**: Complete logging of access control events

## Error Codes

### Identity Registry Errors
- `u1000`: Unauthorized access
- `u1001`: Identity not found  
- `u1002`: Identity already exists
- `u1003`: Invalid identity data

### Access Control Errors
- `u2000`: Unauthorized access
- `u2001`: Permission not found
- `u2002`: Role not found
- `u2003`: Role already exists

## Integration Examples

### Creating a Complete Identity System

```clarity
;; 1. Create identity
(contract-call? .identity-registry create-identity "did:stacks:user-123" u"John Doe")

;; 2. Set up access control
(contract-call? .access-control grant-permission 'SP123... "profile-data" u0)

;; 3. Verify access
(contract-call? .access-control check-permission 'SP123... "profile-data" u0)
```

### Credential Workflow

```clarity
;; Issue credential
(contract-call? .identity-registry issue-credential 
  "did:stacks:user-123" 
  "education" 
  u"Bachelor of Computer Science" 
  (some u31536000) ;; 1 year validity
  none)

;; Verify credential
(contract-call? .identity-registry verify-credential u1)
```

## Best Practices

### Security
- Always validate user permissions before granting access
- Use appropriate error handling for all contract calls
- Implement proper authorization checks

### Performance
- Cache frequently accessed identity data
- Use batch operations where possible
- Optimize for gas efficiency

### Privacy
- Respect user privacy settings
- Use selective disclosure when appropriate
- Implement proper consent mechanisms

## Production Deployment

### Prerequisites
- Stacks wallet with sufficient STX for deployment
- Clarinet CLI for contract compilation
- Access to Stacks network (testnet/mainnet)

### Deployment Commands

```bash
# Compile contracts
clarinet check

# Deploy to testnet
clarinet publish --testnet

# Deploy to mainnet  
clarinet publish --mainnet
```

### Post-Deployment
- Verify contract deployment on Stacks Explorer
- Test all critical functions
- Set up monitoring and alerts
- Configure access controls

## Support

For technical support and questions:
- GitHub Issues: [Create an issue](https://github.com/jokzyagz/decentralized-identity-management/issues)
- Documentation: [Full Documentation](./README.md)
- Community: [Stacks Discord](https://discord.gg/stacks)
