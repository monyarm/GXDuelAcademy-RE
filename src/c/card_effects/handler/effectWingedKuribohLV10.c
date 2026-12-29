#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectWingedKuribohLV10(struct CardEffectArgs *args)
{
    s32 i;
    s32 damage;
    if (!args->negated) {
        CleanupCardActions();
        damage = 0;
        for (i = 0; i <= 4; i++) {
            u8 location = DUEL_FIELD->select.field[OPPONENT(args->player)][i];
            if (location != LOCATION_NONE && !LOCATION_U8_CARD(location).defense_position) {
                SendCardToGraveyard(location,
                                    CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED |
                                        CARD_DESTINATION_GRAVEYARD,
                                    args->location);
                damage += GetOriginalAtk(location);
            }
        }
        ProcessCardActions();
        InflictDamage(OPPONENT(args->player), damage);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
