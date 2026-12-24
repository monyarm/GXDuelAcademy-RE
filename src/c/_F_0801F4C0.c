#include "global.h"
#include "audio_ids.h"
#include "duels.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void PlayMusic(u32 song);
s32 GetNearlyBeatenDuelist(void);

void F_0801F4C0(void) {
    if (!DUEL_FIELD->select.unk_1E_0) return;
    switch (SysState.duel_kind) {
        case 1:
            switch (GetNearlyBeatenDuelist()) {
                case 0:
                    PlayMusic(MUSIC_LINK_DUEL);
                    break;
                case 1:
                    PlayMusic(MUSIC_LINK_DUEL_WINNING);
                    break;
                case 2:
                    PlayMusic(MUSIC_LINK_DUEL_LOSING);
                    break;
            }
            break;
        case 2:
            switch (SysState.duel) {
                DUEL_MUSIC_CASES
                default:
                    switch (GetNearlyBeatenDuelist()) {
                        case 0:
                            PlayMusic(MUSIC_DUEL);
                            break;
                        case 1:
                            PlayMusic(MUSIC_DUEL_WINNING);
                            break;
                        case 2:
                            PlayMusic(MUSIC_DUEL_LOSING);
                            break;
                    }
                    break;
            }
            break;
        case 3:
            PlayMusic(MUSIC_TIMED_DUEL);
            break;
        case 4:
            if (SysState.duel <= 48) PlayMusic(MUSIC_DUEL_PUZZLE);
            else PlayMusic(MUSIC_GIFT_VISIT);
            break;
        case 5:
            PlayMusic(MUSIC_PRACTICAL_EXAM_DUEL);
            break;
    }
}
