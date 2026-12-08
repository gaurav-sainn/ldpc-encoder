# 5-bit Data / 10-bit Codeword Parity Encoder

## Overview
This Verilog project accepts a 5-bit input word and appends five parity bits to form a 10-bit output codeword. The supplied RTL computes each parity bit using XOR operations between selected input bits.

> **Naming note:** The project folder is named `ldpc_encoder`, but the supplied implementation is a small fixed XOR-parity encoder. The source report does not include a documented LDPC parity-check matrix, code construction, or iterative decoding flow. The README therefore describes the implemented circuit without claiming standards-compliant LDPC functionality.

## RTL architecture
- `ldpc_encoder.v` — combinational parity equations with registered codeword and valid output.
- `tb_ldpc_encoder.v` — testbench for one input word.

### Interface
| Signal | Direction | Width | Description |
|---|---|---:|---|
| `clk` | Input | 1 | Clock |
| `rst_n` | Input | 1 | Asynchronous active-low reset |
| `valid_in` | Input | 1 | Indicates valid input data |
| `data_in` | Input | 5 | Input data word |
| `valid_out` | Output | 1 | Registered indication that output is valid |
| `codeword_out` | Output | 10 | `{data_in, parity}` |

## Parity equations
The RTL defines:
- `p1 = u1 XOR u2`
- `p2 = u2 XOR u3`
- `p3 = u3 XOR u4`
- `p4 = u4 XOR u5`
- `p5 = u5 XOR u1`

The output codeword is `{data_in, parity}`. On a rising clock edge, `valid_out` follows `valid_in`; when `valid_in` is high, the codeword is registered. Reset clears both outputs.

## Supplied testbench
The testbench applies input `5'b11001` and expects parity `5'b01010`, giving codeword `10'b11001_01010`. It waits for `valid_out` and prints the input, codeword, and parity comparison.

## Run the simulation
Compile `ldpc_encoder.v` and `tb_ldpc_encoder.v`, set `tb_ldpc_encoder` as the simulation top, and run to completion.

## Scope and limitations
Only one input vector is checked. The source does not define a configurable code rate, parity-check matrix, generator matrix, syndrome checker, or decoder. A formal LDPC implementation would require a specified code construction and verification against that specification.

## Future improvements
- Define the intended code and its generator/parity-check matrix.
- Add a testbench that checks many input vectors against an independent parity model.
- If LDPC behavior is intended, implement and verify the specified LDPC code rather than relying only on these five XOR equations.
