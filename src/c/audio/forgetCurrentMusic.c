#include "global.h"

extern u16 CurrentMusic;

void ForgetCurrentMusic(void) {
    CurrentMusic = 65535;
}
