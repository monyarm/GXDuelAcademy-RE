#ifndef SONG_TRACK_H
#define SONG_TRACK_H

/* a track of the song played (RE/research/sound_engine.md); fields unk_<offset> until named */
struct SongTrack
{
    u8 unk_0[12];
    u16 unk_C;
    s16 song;
    u8 unk_10[15];
    u8 flags;
    u8 volume;
    u8 unk_21[3];
    u8 unk_24;
    u8 unk_25[3];
}; /* size 0x28 */

extern struct SongTrack SongTracks[16];

#endif
