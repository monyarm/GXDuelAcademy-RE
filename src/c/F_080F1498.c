// compiler: agbcc
#include "global.h"
#include "structs/SongTrack.h"

void F_080F1498(void) {
    struct SongTrack *track = SongTracks;
    s32 i;

    for (i = 8; i; i--) {
        if (track->flags & 0x80) {
            track->flags |= 4;
            if (track->flags & 1) {
                track->unk_C = 1;
                track->flags &= ~1;
            }
        }
        track++;
    }
}
