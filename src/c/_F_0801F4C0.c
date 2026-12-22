#include "global.h"
#include "audio_ids.h"
#include "duels.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void PlayMusic(u32 song);
s32 F_0801F484(void);

void F_0801F4C0(void) {
    if (!DUEL_FIELD->select.unk_1E_0) return;
    switch (SysState.duel_kind) {
        case 1:
            switch (F_0801F484()) {
                case 0:
                    PlayMusic(MUSIC_SONG_10);
                    break;
                case 1:
                    PlayMusic(MUSIC_SONG_11);
                    break;
                case 2:
                    PlayMusic(MUSIC_SONG_12);
                    break;
            }
            break;
        case 2:
            switch (SysState.unk_20A) {
                DUEL_MUSIC_CASES
                default:
                    switch (F_0801F484()) {
                        case 0:
                            PlayMusic(MUSIC_SONG_18);
                            break;
                        case 1:
                            PlayMusic(MUSIC_SONG_19);
                            break;
                        case 2:
                            PlayMusic(MUSIC_SONG_20);
                            break;
                    }
                    break;
            }
            break;
        case 3:
            PlayMusic(MUSIC_SONG_04);
            break;
        case 4:
            if (SysState.unk_20A <= 48) PlayMusic(MUSIC_SONG_02);
            else PlayMusic(MUSIC_SONG_03);
            break;
        case 5:
            PlayMusic(MUSIC_SONG_06);
            break;
    }
}
