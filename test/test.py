# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import random
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


async def reset(dut):
    dut._log.info("Reset")
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 2)


async def write_byte(dut, addr, data):
    dut.ui_in.value = data
    dut.uio_in.value = addr << 1            # WR = 0
    await ClockCycles(dut.clk, 1)
    dut.uio_in.value = (addr << 1) | 1      # WR = 1 (flanco de subida)
    await ClockCycles(dut.clk, 2)
    dut.uio_in.value = addr << 1            # WR = 0
    await ClockCycles(dut.clk, 1)


async def multiply(dut, a, b):
    await write_byte(dut, 0, a & 0xFF)
    await write_byte(dut, 1, ((b & 0xF) << 4) | ((a >> 8) & 0xF))
    await write_byte(dut, 2, (b >> 4) & 0xFF)
    await ClockCycles(dut.clk, 3)
    p = 0
    for rsel in range(3):
        dut.uio_in.value = rsel << 3
        await ClockCycles(dut.clk, 1)
        p |= int(dut.uo_out.value) << (8 * rsel)
    return p


@cocotb.test()
async def test_mult(dut):
    clock = Clock(dut.clk, 100, units="ns")
    cocotb.start_soon(clock.start())
    await reset(dut)

    corner = [(0, 0), (1, 1), (4095, 4095), (4095, 1), (1, 4095),
              (2048, 2048), (0xAAA, 0x555)]
    rnd = [(random.randrange(4096), random.randrange(4096)) for _ in range(200)]
    for a, b in corner + rnd:
        p = await multiply(dut, a, b)
        assert p == a * b, f"{a} * {b}: esperado {a*b}, obtenido {p}"
