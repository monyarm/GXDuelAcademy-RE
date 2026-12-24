#include "global.h"
#include "game/duel.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 CostWoodlandSprite(struct CardEffectArgs *args) {
    switch (EffectContext.cost_step) {
        case 0:
            AskQuestion(str_select_equip_card_to_send_to_the_graveya);
            EffectContext.cost_step++;
            break;
        case 1:
            if (PickFieldLocation(PICK_BOTH(PICK_SPELL_TRAP))) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetWoodlandSprite(args, location)) {
                    MoveCardToGraveyard(args->player, location, args->location);
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
