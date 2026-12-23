#include "global.h"

extern u16 CurrentMusic;

void StopMusic(void) {
    CurrentMusic = 65535;
    StopSong();
}
