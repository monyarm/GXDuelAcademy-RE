#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

u16 RunCardDetailScreen(void);
enum EffectHandlerStep EffectCut5518(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (PickFieldLocation(PICK_OPPONENT(PICK_FACE_DOWN_MONSTER | PICK_FACE_DOWN_SPELL_TRAP)))
                    PlaySfx(SOUND_ERROR);
                return EFFECT_HANDLER_STEP_START;
            case 10:
                if (FadeOutDuelDisplay()) return 11;
                return 10;
            case 11:
                if (RunCardDetailScreen()) return 12;
                return 11;
            case 12:
                if (FadeInDuelDisplay()) return 127;
                return 12;
        }
    }
    return 0;
}
