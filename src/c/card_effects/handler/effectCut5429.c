#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

u16 RunCardDetailScreen(void);
enum EffectHandlerStep EffectCut5429(struct CardEffectArgs *args)
{
    s32 i;
    s32 opponent = OPPONENT(args->player);
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                for (i = 5; i <= 10; i++) {
                    if (GetMonsterCardNumber(opponent, i) <= card_total_number &&
                        GetMonsterCardNumber(opponent, i))
                        return EFFECT_HANDLER_STEP_127;
                }
                break;
            case EFFECT_HANDLER_STEP_127:
                if (PickFieldLocation(PICK_OPPONENT(PICK_SPELL_TRAP))) return EFFECT_HANDLER_STEP_10;
                if (SysState.keys_pressed & KEY_B) return EFFECT_HANDLER_STEP_120;
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_10:
                if (FadeOutDuelDisplay()) return 11;
                return EFFECT_HANDLER_STEP_10;
            case 11:
                if (RunCardDetailScreen()) return 12;
                return 11;
            case 12:
                if (FadeInDuelDisplay()) return EFFECT_HANDLER_STEP_127;
                return 12;
        }
    }
    return 0;
}
