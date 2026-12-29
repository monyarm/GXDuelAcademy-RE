#include "global.h"
#include "audio_ids.h"
#include "duels.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void PlayMusic(enum Music song);
s32 GetNearlyBeatenDuelist(void);

void PlayDuelMusic(void) {
    if (!DUEL_FIELD->select.duel_music_enabled) return;
    switch (SysState.duel_kind) {
        case DUEL_KIND_LINK:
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
        case DUEL_KIND_CHARACTER:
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
        case DUEL_KIND_POOL:
            PlayMusic(MUSIC_TIMED_DUEL);
            break;
        case DUEL_KIND_DEMO:
            if (SysState.duel <= 48) PlayMusic(MUSIC_DUEL_PUZZLE);
            else PlayMusic(MUSIC_GIFT_VISIT);
            break;
        case DUEL_KIND_EXAM:
            PlayMusic(MUSIC_PRACTICAL_EXAM_DUEL);
            break;
    }
}
