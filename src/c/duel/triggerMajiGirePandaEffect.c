#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

void TriggerCardEffectEventAtLocation(u32 trigger, u32 values);

s32 TriggerMajiGirePandaEffect(u8 location) {
    s32 player, i;

    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            s32 panda = DUEL_FIELD->select.field[player][i];
            enum CardId id;

            if (panda == LOCATION_NONE) continue;
            if (IS_TOKEN_SLOT(LOCATION_SLOT(panda))) continue;
            if (!LOCATION_CARD(panda).face_up) continue;
            id = card_number_to_id[LOCATION_CARD(panda).card];
            if (id != CARD_MAJI_GIRE_PANDA) continue;
            TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(LOCATION_PLAYER(LOCATION_CARD(panda).zone),
                                                            CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD,
                                                            ORIGIN_GRAVEYARD, panda),
                                             HALVES(LocationAndZone(location, LOCATION_CARD(location).zone),
                                                    LocationAndZone(location, LOCATION_CARD(location).zone)));
        }
    }
    return 1;
}
