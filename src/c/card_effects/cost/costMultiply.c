#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "card_ids.h"
#include "game/card.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 CostMultiply(struct CardEffectArgs *args) {
    char text[256];
    if (EffectContext.cost_step == 0) {
        if (args->player) return 1;
        ReplaceStringInTemplate2(text, str_select_5_s_7_to_offer,
                                 GetCardNameFromOrdId((u16)CardIdToNumber(CARD_KURIBOH)));
        AskQuestion(text);
        EffectContext.cost_step++;
    } else if (PickFieldLocation(PICK_FACE_UP_MONSTER)) {
        u32 location = DUEL_FIELD->select.picked_location;
        if (CanTargetMultiply(args, location)) {
            TributeCard(args->player, location, args->location);
            return 1;
        }
        PlaySfx(SOUND_ERROR);
    }
    return 0;
}
