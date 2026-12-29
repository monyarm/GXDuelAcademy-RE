#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/EffectContext.h"

u16 CardIdToNumber(u16 id);
u16 HasZoneForSpellTrap(u32 player, u32 card);
enum EffectHandlerStep EffectCut5097(struct CardEffectArgs *args)
{
    char text[128];
    s32 player, i;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (HasZoneForSpellTrap(args->player, (u16)CardIdToNumber(CARD_ORD_5098))) {
                for (player = 0; player <= 1; player++) {
                    for (i = 0; i <= 4; i++) {
                        if (GetMonsterCardNumber(player, i) && IsMonsterFaceUp(player, i))
                            return EFFECT_HANDLER_STEP_127;
                    }
                }
            }
            break;
        case EFFECT_HANDLER_STEP_127:
            ReplaceStringInTemplate2(text, str_select_monster_to_equip_5_s_7,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(CARD_ORD_5098)));
            AskQuestion(text);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) {
                FindEmptySpellTrapZone(args->player);
                return EFFECT_HANDLER_STEP_125;
            }
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_125:
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return EFFECT_HANDLER_STEP_124;
    }
    return 0;
}
