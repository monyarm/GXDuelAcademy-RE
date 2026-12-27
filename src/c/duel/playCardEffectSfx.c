#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"

void PlayCardEffectSfx(u16 effect_type) {
    switch (effect_type) {
        case 1:
        case 2:
        case 3:
        case 4:
            PlaySfx(SOUND_CARD_ACTIVATE);
            break;
        case 7:
        case 8:
            PlaySfx(SOUND_EFFECT_TRIGGER);
            break;
    }
}
