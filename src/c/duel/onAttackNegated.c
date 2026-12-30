#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);
s32 IsUmiInEffect(void);

/* the monster's attack was negated: it can attack again only if it, or an Equip Card on it, has a second attack left */
void OnAttackNegated(s32 location) {
    s32 again = 0;
    s32 player = LOCATION_PLAYER(LOCATION_CARD(location).zone);
    s32 i;
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_MATAZA_THE_ZAPPER:
        case CARD_HAYABUSA_KNIGHT:
        case CARD_GRAY_WING:
        case CARD_MASTER_MONK:
        case CARD_CYBER_TWIN_DRAGON:
            if (TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT)) {
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), (u16)location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                again = 1;
            }
            break;
        case CARD_MERMAID_KNIGHT:
            if (TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT) && IsUmiInEffect()) {
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), (u16)location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                again = 1;
            }
            break;
    }
    if (CountLinkedCardsNamed(location, CARD_ORD_5729, 1, MASK_BIT(CARD_LINK_EQUIP))) {
        for (i = 0; i < LOCATION_CARD(location).linked_by_count; i++) {
            s32 linked = LOW_BYTE(LOCATION_CARD(location).linked_by[i]);
            s32 kind = HIGH_BYTE(LOCATION_CARD(location).linked_by[i]);
            s32 use = 0;
            if (card_number_to_id[LOCATION_CARD(linked).card] == CARD_ORD_5729) {
                if (HAS_BIT(MASK_BIT(CARD_LINK_EQUIP), kind))
                    use = TestCardFlagAt(linked, CARD_FLAG_ONCE_PER_TURN_EFFECT) != 0;
                if (TestCardFlagAt(linked, CARD_FLAG_NEGATED)) use = 0;
            }
            if (use) {
                again = 1;
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), (u16)linked,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
            }
        }
    }
    if (!again) QueueActionParam(PLAYER_ACTION(player, ACTION_FORBID_ATTACK), (u16)location);
    else
        QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), (u16)location,
                          CARD_FLAG_ATTACK_DECLARED);
    QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), (u16)location, CARD_FLAG_POSITION_FIXED);
}
