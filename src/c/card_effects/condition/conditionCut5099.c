#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

// used only by cut card 5099 (Soul Exchange); names from the Konami card id (YGOPRODeck)
s32 ConditionCut5099(struct CardEffectArgs *args) {
    s32 i;
    if (DUEL_FIELD->select.phase != PHASE_MAIN_1) return 0;
    if (!CountMonsters(args->player)) return 0;
    if (!IsTributingAllowed()) return 0;
    for (i = 0; i < 5; i++) {
        u16 card = GetMonsterCardNumber(args->player, i);
        if (card && IsMonsterFaceUp(args->player, i)) {
            switch (card_number_to_id[card]) {
                case CARD_ORD_4268:
                case CARD_CATAPULT_TURTLE:
                case CARD_CANNON_SOLDIER:
                case CARD_TOON_CANNON_SOLDIER:
                    return 1;
            }
        }
    }
    if (Duelist[args->player].normal_summon_used) return 0;
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        u32 location = Duelist[args->player].hand[i];
        u32 race = LOCATION_U8_CARD(location).race;
    }
    return 0;
}
