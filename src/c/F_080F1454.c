// compiler: agbcc
#include "global.h"
#include "structs/SongTrack.h"

void F_080F1454(s32 song) {
    struct SongTrack *track = SongTracks;
    s32 i;

    for (i = 8; i; i--) {
        if (track->flags & 0x80 && track->song == song) {
            track->flags |= 4;
            if (track->flags & 1) {
                track->unk_C = 1;
                track->flags &= ~1;
            }
        }
        track++;
    }
}
