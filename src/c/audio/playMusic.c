#include "global.h"

extern u16 CurrentMusic;

void PlayMusic(u32 a0) {
    if (CurrentMusic != a0) {
        CurrentMusic = a0;
        PlaySong(a0);
    }
}
