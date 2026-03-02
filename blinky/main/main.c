#include <stdio.h>
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"

extern int gpio_config_asm (void);
extern int gpio_on_asm (void);
extern int gpio_off_asm (void);

void app_main(void)
{
    int re = gpio_config_asm();
    printf("Ret = %i", re);
    while(1) {
        printf("GPIO = 1\n");
        re = gpio_on_asm();
        printf("Ret = %i", re);
        vTaskDelay(pdMS_TO_TICKS(2000));

        printf("GPIO = 0\n");
        re = gpio_off_asm();
        printf("Ret = %i", re);
        vTaskDelay(pdMS_TO_TICKS(2000));
    }

}
