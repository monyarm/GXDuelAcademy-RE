#include "global.h"

extern u16 CurrentMusic;

void PlayMusic(u32 song) {
    if (CurrentMusic != song) {
        CurrentMusic = song;
        PlaySong(song);
    }
}
