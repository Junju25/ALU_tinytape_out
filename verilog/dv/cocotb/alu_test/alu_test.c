#include <firmware_apis.h>

void main() {

    ManagmentGpio_outputEnable();
    ManagmentGpio_write(0);

    // Entradas A, B, M y S
    for (int i = 8; i <= 18; i++) {
        GPIOs_configure(i, GPIO_MODE_USER_STD_INPUT_NOPULL);
    }

    // Salidas Y
    for (int i = 19; i <= 26; i++) {
        GPIOs_configure(i, GPIO_MODE_USER_STD_OUTPUT);
    }

    // Banderas y terminales reservados
    for (int i = 27; i <= 31; i++) {
        GPIOs_configure(i, GPIO_MODE_USER_STD_BIDIRECTIONAL);
    }

    GPIOs_loadConfigs();

    ManagmentGpio_write(1);

    return;
}
