// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void RequestSong(u32 song, u32 fade_in_speed) {
    SoundDriver.requested_song = song;
    SoundDriver.fade_in_speed = fade_in_speed;
    SoundDriver.sample_list_track = 0;
    SoundDriver.requested_instruments = NULL;
    SoundDriver.plays_optional_parts = 255;
    SoundDriver.requested_tempo = 0x100;
}
