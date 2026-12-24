// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void RequestSong(u32 song, u32 a) {
    SoundDriver.requested_song = song;
    SoundDriver.fade_in_speed = a;
    SoundDriver.unk_38B = 0;
    SoundDriver.unk_10 = 0;
    SoundDriver.unk_39C = 255;
    SoundDriver.unk_374 = 0x100;
}
