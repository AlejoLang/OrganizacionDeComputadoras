#include <stdio.h>

extern int gpio_config_asm(int pin, int mode);
extern int gpio_set_state_asm(int pin, int state);
extern int gpio_get_state_asm(int pit);

void app_main(void)
{
    gpio_config_asm(1, 1);
    gpio_config_asm(4, 0);
    while (1) {
        int s = gpio_get_state_asm(4);
        if(s) {
            gpio_set_state_asm(1, s);
        }
    }
    

}
