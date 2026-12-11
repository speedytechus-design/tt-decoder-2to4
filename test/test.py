# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0
# Assignment 22, Talha Ali: 2-to-4 decoder test (all 8 input combinations of E, A, B; A is the MSB)

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, Timer


@cocotb.test()
async def test_decoder(dut):
    dut._log.info("Start")
    clock = Clock(dut.clk, 10, unit="us")
    cocotb.start_soon(clock.start())
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 2)
    dut.rst_n.value = 1

    dut._log.info(" E A B | D3 D2 D1 D0")
    for e in (0, 1):
        for a in (0, 1):
            for b in (0, 1):
                dut.ui_in.value = (e << 2) | (b << 1) | a
                await Timer(25, unit="us")
                d = int(dut.uo_out.value) & 0xF
                # enabled (E = 0): only output number AB (A is the MSB) is low; disabled (E = 1): all high
                expected = 0xF if e else (0xF & ~(1 << (2 * a + b)))
                dut._log.info(f" {e} {a} {b} |  {d >> 3 & 1}  {d >> 2 & 1}  {d >> 1 & 1}  {d & 1}")
                assert d == expected, f"E={e} B={b} A={a}: got {d:04b}, expected {expected:04b}"
                assert (int(dut.uo_out.value) >> 4) == 0
    dut._log.info("All 8 combinations match the truth table")
