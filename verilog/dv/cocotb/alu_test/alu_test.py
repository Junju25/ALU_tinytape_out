from caravel_cocotb.caravel_interfaces import *
import cocotb
from cocotb.triggers import Timer


@cocotb.test()
@report_test
async def alu_test(dut):

    caravelEnv = await test_configure(dut)

    await caravelEnv.wait_mgmt_gpio(1)

    async def verificar(A, B, M, S, esperado):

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

        cocotb.log.info(
            f"PASS: A={A}, B={B}, M={M}, S={S}, Y={Y}"
        )

    # Operaciones aritmeticas
    await verificar(5, 3, 0, 0, 8)
    await verificar(15, 1, 0, 0, 16)
    await verificar(9, 4, 0, 1, 5)
    await verificar(6, 7, 0, 2, 42)
    await verificar(15, 15, 0, 2, 225)
    await verificar(3, 2, 0, 3, 17)

    # Operaciones logicas
    await verificar(10, 12, 1, 0, 8)
    await verificar(10, 12, 1, 1, 14)
    await verificar(10, 12, 1, 2, 7)
    await verificar(10, 12, 1, 3, 1)

    cocotb.log.info("[TEST] ALU PASSED")
