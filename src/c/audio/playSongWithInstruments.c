#include "global.h"
#include "structs/SoundDriver.h"

void PlaySong(s32 song);

void PlaySongWithInstruments(s32 song, const u16 *instruments) {
    PlaySong(song);
    SoundDriver.requested_instruments = instruments;
}
