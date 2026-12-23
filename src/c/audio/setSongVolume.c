// compiler: agbcc
#include "global.h"
#include "structs/SongTrack.h"

/* sets the volume of a song, 0..16; negative: 15 */
void SetSongVolume(s32 song, s32 volume) {
    struct SongTrack *track;
    s32 i;

    if (volume < 0) volume = 15;
    if (volume > 16) volume = 16;
    track = SongTracks;
    for (i = 0; i < 16; i++) {
        if (track->flags & 0x80 && track->song == song) track->volume = volume;
        track++;
    }
}
