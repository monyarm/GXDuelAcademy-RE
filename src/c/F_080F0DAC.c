// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void RequestSong(s32 song);

void F_080F0DAC(s32 song) {
    RequestSong(song);
}

/* whether a song plays */
s32 F_080F0DB8(s32 song) {
    if (SoundDriver.flags & 0x80) return SoundDriver.song == song;
    return 0;
}
