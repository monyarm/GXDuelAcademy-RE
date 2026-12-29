#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

void FlipFieldCard(u32 player, u32 location, u32 unused);
void GainLifePoints(u32 player, u32 amount);

/* turns all face-down monsters face-up, then counts the Effect Monsters on the field: Ceasefire deals 500 damage
   for each, The Spell Absorbing Life gives 400 Life Points for each */
enum EffectHandlerStep EffectFlipAllAndDamage(struct CardEffectArgs *args)
{
    s32 player, i;
    s32 count;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            for (player = 0; player <= 1; player++)
                for (i = 0; i <= 4; i++) {
                    u32 location = DUEL_FIELD->select.field[player][i];

                    if (location == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;
                    if (!LOCATION_U8_CARD(location).face_up) FlipFieldCard(args->player, location, 0);
                }
            return 127;
        case 127:
            count = 0;
            for (player = 0; player <= 1; player++)
                for (i = 0; i <= 4; i++) {
                    u32 location = DUEL_FIELD->select.field[player][i];

                    if (location == LOCATION_NONE || IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;
                    if (IsEffectMonster(LOCATION_U8_CARD(location).card)) count++;
                    switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                        case CARD_METAL_REFLECT_SLIME:
                        case CARD_ORD_5935:
                        case CARD_RED_GADGET_STRONGHOLD:
                            count++;
                    }
                }
            if (count > 0) {
                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_CEASEFIRE:
                        InflictDamage(OPPONENT(args->player), count * 500);
                        break;
                    case CARD_THE_SPELL_ABSORBING_LIFE:
                        GainLifePoints(args->player, count * 400);
                        break;
                }
            }
            return 120;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
