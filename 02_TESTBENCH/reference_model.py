#!/usr/bin/env python3
"""
EduReg-8 Golden Python Reference Model
Provides exact bit-level arithmetic and flag calculation for verification.
"""

def alu_op(op, a, b):
    a = a & 0xFF
    b = b & 0xFF
    res = 0
    c = 0
    v = 0

    if op == 0x0: # NOP
        return 0, 0, 0, 0
    elif op == 0x1: # LDI
        res = b
        c = 0
        v = 0
    elif op == 0x2: # MOV
        res = a
        c = 0
        v = 0
    elif op == 0x3: # ADD
        sum_9b = a + b
        res = sum_9b & 0xFF
        c = 1 if sum_9b > 0xFF else 0
        a7 = (a >> 7) & 1
        b7 = (b >> 7) & 1
        r7 = (res >> 7) & 1
        v = 1 if (a7 == b7 and r7 != a7) else 0
    elif op == 0x4: # SUB
        diff_9b = a - b
        res = diff_9b & 0xFF
        c = 1 if a >= b else 0 # No-borrow convention
        a7 = (a >> 7) & 1
        b7 = (b >> 7) & 1
        r7 = (res >> 7) & 1
        v = 1 if (a7 != b7 and r7 != a7) else 0
    elif op == 0x5: # AND
        res = a & b
        c = 0
        v = 0
    elif op == 0x6: # OR
        res = a | b
        c = 0
        v = 0
    elif op == 0x7: # XOR
        res = a ^ b
        c = 0
        v = 0
    elif op == 0x8: # NOT
        res = (~a) & 0xFF
        c = 0
        v = 0
    elif op == 0x9: # INC
        res = (a + 1) & 0xFF
        c = 1 if a == 0xFF else 0
        v = 1 if a == 0x7F else 0
    elif op == 0xA: # DEC
        res = (a - 1) & 0xFF
        c = 1 if a != 0x00 else 0 # No-borrow
        v = 1 if a == 0x80 else 0
    elif op == 0xB: # SHL
        res = (a << 1) & 0xFF
        c = (a >> 7) & 1
        v = 0
    elif op == 0xC: # SHR
        res = (a >> 1) & 0xFF
        c = a & 1
        v = 0
    elif op == 0xD: # CMP
        diff_9b = a - b
        res = diff_9b & 0xFF
        c = 1 if a >= b else 0
        a7 = (a >> 7) & 1
        b7 = (b >> 7) & 1
        r7 = (res >> 7) & 1
        v = 1 if (a7 != b7 and r7 != a7) else 0
    elif op == 0xE: # READ
        res = a
        c = 0
        v = 0
    elif op == 0xF: # CLR
        res = 0x00
        c = 0
        v = 0

    z = 1 if res == 0 else 0
    return res, z, c, v

if __name__ == '__main__':
    print("Testing EduReg-8 Golden Reference Model...")
    # Self-test ADD overflow: +127 + 1 = +128 -> signed overflow
    res, z, c, v = alu_op(0x3, 0x7F, 0x01)
    assert res == 0x80 and z == 0 and c == 0 and v == 1, f"ADD overflow test failed: res={hex(res)} v={v}"
    # SUB borrow test: 5 - 10 = -5 -> borrow (C=0)
    res, z, c, v = alu_op(0x4, 0x05, 0x0A)
    assert res == 0xFB and z == 0 and c == 0 and v == 0, f"SUB borrow test failed: res={hex(res)} c={c}"
    print("Golden model self-tests passed!")
