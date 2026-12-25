#include "global.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

s32 SelectTargetMassDriver(struct CardEffectArgs *args) {
    s32 i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            for (i = 0; i < 5; i++) {
                u32 location = TargetSelect.field[args->player][i];
                if (location != LOCATION_NONE &&
                    (u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location)) {
                    if (!(u16)TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED)) {
                        AskYesOrNoQuestion(str_will_you_offer_a_monster_on_your_field_t);
                        EffectContext.select_target_step = 1;
                        return 0;
                    }
                    AskYesOrNoQuestion(str_select_monster_to_offer_as_a_tribute);
                    EffectContext.select_target_step = 2;
                    return 0;
                }
            }
            return 1;
        case 1:
            if (!PromptState.answer) return 1;
            AskYesOrNoQuestion(str_select_monster_to_offer_as_a_tribute);
            EffectContext.select_target_step = 2;
            return 0;
        case 2:
            if (PickFieldLocation(PICK_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if ((u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location)) {
                    SelectEffectTarget(args, location);
                    TributeCard(args->player, location, args->location);
                    return 1;
                }
            }
            return 0;
    }
    return 0;
}
