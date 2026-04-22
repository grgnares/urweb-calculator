
# Secure Calculator in Ur/Web

This repository contains a simple calculator web application implemented in **Ur/Web** for coursework in **Secure Systems and Open-Source Intelligence**.

## Overview

The project evaluates whether **Ur/Web** supports **secure web application development by design**.  
It translates a simple PHP calculator into Ur/Web while preserving the same core functionality.

The calculator allows users to:

- enter two values
- choose an operator
- calculate a result
- receive an error message for invalid input

## Security Focus

The Ur/Web version was developed to address:

- reflected XSS risk
- parameter tampering
- division by zero

It does this through:

- typed form handling
- explicit input validation
- typed XML output
- division-by-zero checks

## Files

- `calculator.ur` – main Ur/Web source
- `calculator.urs` – Ur/Web interface/signature file
- `calculator.urp` – project configuration

## Build and Run

Compile the project:

```bash
urweb calculator

## Run the executable:

./calculator.exe

## Open in your browser

http://localhost:8080/Calculator/main
