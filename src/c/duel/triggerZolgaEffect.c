#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"

void TriggerCardEffectEventAtLocation(u32, u32);

void TriggerZolgaEffect(s32 location) {
    if (card_number_to_id[LOCATION_CARD(location).card] == CARD_ZOLGA)
        TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(MonsterRecord.player,
                                                        CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD, ORIGIN_MONSTER,
                                                        location),
                                         0);
}
