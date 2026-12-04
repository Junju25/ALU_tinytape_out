# SPDX-License-Identifier: Apache-2.0

from caravel_cocotb.caravel_interfaces import *
import cocotb
from cocotb.triggers import Timer


@cocotb.test()
@report_test
async def alu_test(dut):

    caravelEnv = await test_configure(dut)

    await caravelEnv.wait_mgmt_gpio(1)

    caravelEnv.release_gpio((31, 27))

    async def verificar(A, B, M, S, esperado, flags=None):

        caravelEnv.drive_gpio_in((11, 8), A)
        caravelEnv.drive_gpio_in((15, 12), B)
        caravelEnv.drive_gpio_in(16, M)
        caravelEnv.drive_gpio_in((18, 17), S)

        await Timer(1000, units="ns")

        Y = caravelEnv.monitor_gpio(26, 19).integer

        assert Y == esperado, (
            f"Error: A={A}, B={B}, M={M}, S={S}, "
            f"Y={Y}, esperado={esperado}"
        )

        if flags is not None:

            F = caravelEnv.monitor_gpio(29, 27).integer

            assert F == flags, (
                f"Error FLAGS: A={A}, B={B}, S={S}, "
                f"F={F}, esperado={flags}"
            )

        cocotb.log.info(
            f"PASS: A={A}, B={B}, M={M}, S={S}, Y={Y}, "
            f"FLAGS esperadas={flags}"
        )

    # Operaciones aritmeticas
    await verificar(5, 3, 0, 0, 8, 0)
    await verificar(15, 1, 0, 0, 16, 1)
    await verificar(9, 4, 0, 1, 5, 0)
    await verificar(3, 5, 0, 1, 30, 1)
    await verificar(6, 7, 0, 2, 42, 0)
    await verificar(15, 15, 0, 2, 225, 0)
    await verificar(3, 2, 0, 3, 17, 1)

    # Division entre cero
    caravelEnv.drive_gpio_in((11, 8), 3)
    caravelEnv.drive_gpio_in((15, 12), 0)

    await Timer(1000, units="ns")

    assert caravelEnv.monitor_gpio(29).integer == 1, (
        "Error: division entre cero no detectada"
    )

    cocotb.log.info("PASS: Division entre cero")

    # Operaciones logicas
    await verificar(10, 12, 1, 0, 8)
    await verificar(10, 12, 1, 1, 14)
    await verificar(10, 12, 1, 2, 7)
    await verificar(10, 12, 1, 3, 1)

    # Verificar OEB en modo logico
    for patron in (0b000, 0b111, 0b101, 0b010):

        caravelEnv.drive_gpio_in((29, 27), patron)

        await Timer(1000, units="ns")

        F = caravelEnv.monitor_gpio(29, 27).integer

        assert F == patron, (
            f"Error OEB: GPIO no liberados, "
            f"F={F}, esperado={patron}"
        )

        cocotb.log.info(f"PASS OEB: patron={patron:03b}")

    # Liberar las entradas externas
    caravelEnv.release_gpio((29, 27))

    # Regresar al modo aritmetico
    await verificar(15, 1, 0, 0, 16, 1)
    await verificar(5, 3, 0, 0, 8, 0)

    cocotb.log.info("[TEST] ALU PASSED")
