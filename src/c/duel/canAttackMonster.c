#include "global.h"
#include "card_ids.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

s32 GetToonClass(u16 card);
u16 HasFaceUpToonMonster(u32 player);
enum CardId GetFieldInEffect(void);
s32 CountFaceUpMonsters(s32 player, enum CardId card, s32 exclude);

/* 1 when a monster may attack another as far as cards that forbid it go: Toon monsters attack Toon monsters first,
   Marauding Captain protects the other Warriors */
s32 CanAttackMonster(u16 attacker, u16 target) {
    s32 player = LOCATION_PLAYER(LOCATION_CARD(target).zone);
    u32 card = LOCATION_CARD(target).card;

    switch (GetToonClass(LOCATION_CARD(attacker).card)) {
        case 1:
        case 2:
            if (HasFaceUpToonMonster(player) && GetToonClass(card) == 0) return 0;
            return 1;
    }
    switch (card_number_to_id[card]) {
        case CARD_ORD_5069: {
            enum CardId field = GetFieldInEffect();

            if (field == CARD_UMI || field == CARD_A_LEGENDARY_OCEAN) return 0;
        } break;
        case CARD_ORD_5710:
            return 0;
    }
    if (LOCATION_CARD(target).race == TYPE_WARRIOR && LOCATION_CARD(target).face_up &&
        CountFaceUpMonsters(player, CARD_MARAUDING_CAPTAIN, target) > 0)
        return 0;
    return 1;
}
