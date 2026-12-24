// compiler: agbcc
#include "global.h"
#include "structs/SongTrack.h"

/* sets the volume of the tracks a song has among the last 8, from the share `a` and the level `b` */
s32 SetLastTracksVolume(s32 song, s32 a, s32 b) {
    struct SongTrack *track;
    s32 i, volume = 16 - (b * a >> 4);

    for (track = &SongTracks[4], i = 0; i < 8; track++, i++)
        if (track->flags & 0x80 && track->song == song) track->unk_24 = volume;
    return volume;
}
