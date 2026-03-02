#include <stdio.h>

extern void sistema_autenticacion(void);
extern int verificar_password(const char* input);
extern void funcion_privilegiada(void);

void app_main(void) {
  sistema_autenticacion();
}