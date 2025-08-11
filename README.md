# Noir ZK Circuits – CLI Usage Guide

This project demonstrates compiling, executing, proving, and verifying a **Zero-Knowledge Proof** using Noir (`nargo`) and Barretenberg (`bb`).

## Prerequisites
Make sure you have:
- [Noir](https://noir-lang.org/) installed (`nargo` CLI)
- [Barretenberg](https://github.com/AztecProtocol/barretenberg) installed (`bb` CLI)

---

## Commands Overview

### 1. Compile the Circuit
```bash
nargo compile
```

Compiles the Noir circuit source code (.nr files) into an R1CS-like representation and outputs:
- target/zk_circuit.json – circuit bytecode
- target/manifest.json – metadata

### 2. Execute the circuit

```bash
nargo execute
```

Runs the circuit with provided input values, generating:
- Witness file (target/zk_circuit.gz) containing computed intermediate values.

### 3. Generate the Proof

```bash
bb prove -b ./target/zk_circuit.json -w ./target/zk_circuit.gz -o ./target
```

Uses Barretenberg to:
- Read the compiled circuit (.json) and witness (.gz)
- Create a zero-knowledge proof (target/proof)
- Save public inputs in target/public_inputs

### 4. Generate the Verification Key

```bash
bb write_vk -b ./target/zk_circuit.json -o ./target
```

Creates a Verification Key (target/vk) from the compiled circuit.
The verification key is required to verify proofs.

### 5. Verify the Proof

```bash
bb verify -k ./target/vk -p ./target/proof
```

Checks the validity of the proof against:
- The verification key (vk)
- The provided proof file (proof)

If successful:

```bash
Proof verified successfully
```

## Resources
- 📖 **Noir Documentation** – [https://noir-lang.org/docs](https://noir-lang.org/docs)  
- 🛠 **Barretenberg GitHub** – [https://github.com/AztecProtocol/barretenberg](https://github.com/AztecProtocol/barretenberg)  
- 📹 **ZK Proofs Intro (YouTube)** – [https://youtu.be/Qr2vxB7X1WA](https://youtu.be/Qr2vxB7X1WA)  
