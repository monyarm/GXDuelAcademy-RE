#include "global.h"
#include "audio_ids.h"

extern u16 CurrentMusic;

void PlayMusic(enum Music song) {
    if (CurrentMusic != song) {
        CurrentMusic = song;
        PlaySong(song);
    }
}
