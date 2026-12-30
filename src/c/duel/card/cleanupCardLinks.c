#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void UnlinkCard(u32 location);
void QueueUnlinkCardAction(u16 location, u32 source);
void QueueUnlinkCardWithTemporaryLinks(u16 location, u32 source);

/* a card leaves the field: what the cards linked to it do */
void CleanupCardLinks(s32 location) {
    s32 i;

    CleanupCardActions();
    for (i = 0; i < LOCATION_CARD(location).linked_by_count; i++) {
        u16 linked = LOW_BYTE(LOCATION_CARD(location).linked_by[i]);
        s32 kind = LINK_KIND(LOCATION_CARD(location).linked_by[i]);
        s32 destroyed = 0;
        s32 stays = 0;

        switch (kind) {
            case CARD_LINK_EQUIP:
                switch (card_number_to_id[LOCATION_CARD(linked).card]) {
                    case CARD_SNATCH_STEAL:
                    case CARD_PREMATURE_BURIAL:
                    case CARD_AUTONOMOUS_ACTION_UNIT:
                    case CARD_BIG_BANG_SHOT:
                    case CARD_FULFILLMENT_OF_THE_CONTRACT:
                    case CARD_RE_FUSION:
                        UnlinkCard(linked);
                        QueueUnlinkCardAction(linked, location);
                        break;
                }
                destroyed = 1;
                break;
            case CARD_LINK_UNION:
            case CARD_LINK_ABSORBED:
            case CARD_LINK_UNK_8:
                destroyed = 1;
                break;
            case CARD_LINK_WHILE_ON_FIELD:
                if (!IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
                    if (card_number_to_id[LOCATION_CARD(location).card] == CARD_GRADIUS &&
                        card_number_to_id[LOCATION_CARD(linked).card] == CARD_GRADIUS_OPTION) {
                        destroyed = 1;
                    }
                    switch (card_number_to_id[LOCATION_CARD(linked).card]) {
                        case CARD_SPELLBINDING_CIRCLE:
                        case CARD_ORD_4736:
                        case CARD_ORD_4746:
                        case CARD_NIGHTMARE_WHEEL:
                            stays = 1;
                            break;
                    }
                }
                if (!destroyed && !stays) QueueUnlinkCardAction(linked, location);
                break;
            case CARD_LINK_THIS_TURN:
                switch (card_number_to_id[LOCATION_CARD(linked).card]) {
                    case CARD_GRACEFUL_DICE:
                    case CARD_SKULL_DICE:
                    case CARD_REINFORCEMENTS:
                    case CARD_CASTLE_WALLS:
                    case CARD_RUSH_RECKLESSLY:
                    case CARD_THE_RELIABLE_GUARDIAN:
                    case CARD_SNAKE_FANG:
                    case CARD_MASK_OF_WEAKNESS:
                    case CARD_LIMITER_REMOVAL:
                    case CARD_DEAL_OF_PHANTOM:
                    case CARD_CURSE_OF_AGING:
                    case CARD_THE_BIG_MARCH_OF_ANIMALS:
                    case CARD_RISING_ENERGY:
                        QueueUnlinkCardWithTemporaryLinks(linked, location);
                        break;
                }
                break;
        }
        if (destroyed) {
            SendCardToGraveyard(linked,
                                CARD_MOVE_BY(LOCATION_PLAYER(LOCATION_CARD(linked).zone)) |
                                    CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                (u16)location);
        }
    }
    ProcessCardActions();
}
