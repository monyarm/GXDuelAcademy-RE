#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/DuelState.h"

void PlayCardEffectSfx(CardCutIn16 kind) {
    switch (kind) {
        case CUT_IN_SUMMONED:
        case CUT_IN_UNUSED_2:
        case CUT_IN_DECK_TOP_CARD:
        case CUT_IN_UNUSED_4:
            PlaySfx(SOUND_CARD_ACTIVATE);
            break;
        case CUT_IN_SUMMON_FROM_HAND:
        case CUT_IN_HIGHLIGHT:
            PlaySfx(SOUND_EFFECT_TRIGGER);
            break;
    }
}
