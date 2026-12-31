#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void SendCardToGraveyard(s32 location, CardDestination16 destination, u16 by);
s32 FindFreeMonsterZone(u32 player, u32 skip);
s32 FindFreeSpellTrapZone(u32 player, u32 taken);
s32 SwitchControl(u16 location, u32 skip);
void ActionMoveCard(u32 location, u32 place);

/* a card's lasting effect is negated or works again: undo or redo what it did to the field; `occupied` collects the
   zones of each player that cards on their way will need */
void ChangeNegatedCardEffect(s32 location, u16 negated, u16 *occupied) {
    s32 i;
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_SNATCH_STEAL: {
            if (LOCATION_CARD(location).link_target != LOCATION_NONE) {
                s32 target = LOCATION_CARD(location).link_target;
                if (PLACE_ZONE(LOCATION_CARD(target).zone) == ZONE_MONSTER) {
                    s32 player = LOCATION_PLAYER(LOCATION_CARD(location).zone);
                    if (negated) player = 1 - player;
                    if (player != LOCATION_PLAYER(LOCATION_CARD(target).zone)) {
                        if (FindFreeMonsterZone(player, occupied[player]) == -1)
                            SendCardToGraveyard(target,
                                                CARD_MOVE_BY(LOCATION_PLAYER(LOCATION_CARD(location).zone)) |
                                                    CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                                location);
                        else {
                            u32 taken = occupied[player];
                            occupied[player] |= SwitchControl(target, taken);
                        }
                    }
                }
            }
            break;
        }
        case CARD_GROUND_COLLAPSE:
            for (i = 0; i < LOCATION_CARD(location).linked_by_count; i++) {
                u32 kind = LOCATION_CARD(location).linked_by[i] >> 8;
                u8 linked = LOCATION_CARD(location).linked_by[i];
                if (kind == CARD_LINK_WHILE_ON_FIELD)
                    QueueActionParams(PLAYER_ACTION(LOCATION_PLAYER(LOCATION_CARD(location).zone),
                                                    ACTION_BLOCK_MONSTER_ZONE),
                                      linked, !negated);
            }
            break;
        case CARD_EMBODIMENT_OF_APOPHIS:
        case CARD_METAL_REFLECT_SLIME:
        case CARD_ORD_5935:
            if (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_MONSTER && negated) {
                s32 player = LOCATION_PLAYER(LOCATION_CARD(location).zone);
                s32 zone = FindFreeSpellTrapZone(player, occupied[player]);
                if (zone == -1)
                    SendCardToGraveyard(
                        location, CARD_MOVE_BY(player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                        location);
                else {
                    ActionMoveCard(location, CARD_PLACE(player, ZONE_SPELL_TRAP, zone,
                                                        LOCATION_CARD(location).face_up, 0));
                    occupied[player] |= MASK_BIT(zone + ZONE_SPELL_TRAP);
                }
            }
            break;
        case CARD_RED_GADGET_STRONGHOLD:
            if (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_MONSTER && negated)
                SendCardToGraveyard(location,
                                    CARD_MOVE_BY(LOCATION_PLAYER(LOCATION_CARD(location).zone)) |
                                        CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                    location);
            break;
    }
}
