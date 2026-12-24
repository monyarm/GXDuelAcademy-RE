#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"

void TriggerCardEffectEventAtLocation(u32, u32);

void TriggerZolgaEffect(s32 location) {
    if (card_number_to_id[LOCATION_CARD(location).card] == CARD_ZOLGA)
        TriggerCardEffectEventAtLocation((MonsterRecord.player << 31) | 0x1C600000 | (location & 0xFF), 0);
}
