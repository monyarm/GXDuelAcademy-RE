#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void TriggerCardEffectEventAtLocation(u32, u32);

void UseFusionGate(void) {
    s32 player;

    for (player = 0; player < 2; player++) {
        u32 location = DUEL_FIELD->select.field[player][10];
        if (location == LOCATION_NONE) continue;
        if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;
        if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) continue;
        if (card_number_to_id[LOCATION_CARD(location).card] == CARD_FUSION_GATE) {
            TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(0, 0, ORIGIN_FACE_UP, location), 0);
            DUEL_FIELD->select.command_running = 0;
            return;
        }
    }
    DUEL_FIELD->select.command_running = 0;
}
