#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 CostCathedralOfNobles(struct CardEffectArgs *args) {
    char text[256];
    if (args->origin != ORIGIN_FACE_UP) return 1;
    if (EffectContext.cost_step == 0) {
        ReplaceStringInTemplate2(text, str_select_5_s_7_to_send_to_the_graveyard,
                                 GetCardNameFromOrdId((u16)CardIdToNumber(CARD_MYSTICAL_BEAST_SERKET)));
        AskQuestion(text);
        EffectContext.cost_step++;
    } else if (PickFieldLocation(PICK_MONSTER)) {
        u32 location = DUEL_FIELD->select.picked_location;
        if (location != LOCATION_NONE &&
            card_number_to_id[LOCATION_U8_CARD(location).card] == CARD_MYSTICAL_BEAST_SERKET &&
            (u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location)) {
            CleanupCardActions();
            SendCardToGraveyard(location,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
            SendCardToGraveyard(args->location,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
            ProcessCardActions();
            return 1;
        }
        PlaySfx(SOUND_ERROR);
    }
    return 0;
}
