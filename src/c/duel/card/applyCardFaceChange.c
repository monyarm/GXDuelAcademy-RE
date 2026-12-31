#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "card_predicates/exodia_piece_cases.inc"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

void QueueActionParams(enum Action action, u32 a, u32 b);
void CleanupCardLinks(s32 location);
void FreeBlockedZones(s32 location);
void SendCardToGraveyard(s32 location, CardDestination16 destination, u16 source);
void ActionMoveCard(u32 location, u32 place);
s32 IsUnionMonster(u16 card);
s32 IsFlipEffectMonster(u16 card);
void UseOncePerTurnEffect(s32 location);
s32 TryTriggerCardEffect(u32 trigger, u32 value);

/* the player on whose side a card is */
#define SIDE_OF(location) LOCATION_PLAYER(LOCATION_CARD(location).zone)

static inline s32 SideOf(s32 location) {
    return SIDE_OF(location);
}

#define DESTROYED_BY(player) CARD_MOVE_BY(player) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD

#define TRIGGER_POSITION_CHANGE(location) \
    TryTriggerCardEffect(                 \
        EFFECT_TRIGGER(SIDE_OF(location), CARD_EFFECT_EVENT_POSITION_CHANGED, ORIGIN_MONSTER, location), 0)

/* a Union Monster may equip itself again this turn */
#define ALLOW_UNION_EFFECT(location)                                                                   \
    if (IsUnionMonster(LOCATION_CARD(location).card))                                                  \
    QueueActionParams(PLAYER_ACTION(LOCATION_PLAYER(location), ACTION_SET_CARD_FLAG), (u16)(location), \
                      CARD_FLAG_ONCE_PER_TURN_EFFECT_2)

/* destroys every face-up Giant Kozaky when no Kozaky other than the card at `location` is face up */
#define DESTROY_GIANT_KOZAKYS(player, zone, location)                                                    \
    for (player = 0; player < 2 && no_kozaky; player++)                                                  \
        for (zone = 0; zone < 5 && no_kozaky; zone++) {                                                  \
            u32 other = DUEL_FIELD->select.field[player][zone];                                          \
                                                                                                         \
            if (other != LOCATION_NONE && other != location && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(other))) \
                switch (card_number_to_id[LOCATION_U8_CARD(other).card]) {                               \
                    case CARD_KOZAKY:                                                                    \
                        if (LOCATION_U8_CARD(other).face_up) no_kozaky = 0;                              \
                }                                                                                        \
        }                                                                                                \
    if (no_kozaky)                                                                                       \
        for (player = 0; player < 2; player++)                                                           \
            for (zone = 0; zone < 5 && no_kozaky; zone++) {                                              \
                s32 other = DUEL_FIELD->select.field[player][zone];                                      \
                                                                                                         \
                if (other != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(other)))                  \
                    switch (card_number_to_id[LOCATION_CARD(other).card]) {                              \
                        case CARD_GIANT_KOZAKY:                                                          \
                            if (LOCATION_CARD(other).face_up)                                            \
                                SendCardToGraveyard(other, DESTROYED_BY(SideOf(location)), location);    \
                    }                                                                                    \
            }

/* what follows from a card's having been turned face-down (or face-up, when it was face-down before);
   tells whether an effect was triggered */
u16 ApplyCardFaceChange(s32 player, s32 location, u16 was_face_down, u16 activate_flip_effect) {
    s32 i, zone;

    if (!was_face_down) {
        CleanupCardLinks(location);
        switch (card_number_to_id[LOCATION_CARD(location).card]) {
            case CARD_GROUND_COLLAPSE:
            case CARD_OJAMA_KING:
                FreeBlockedZones(location);
                break;
            case CARD_EMBODIMENT_OF_APOPHIS:
            case CARD_METAL_REFLECT_SLIME:
            case CARD_ORD_5935: { /* back to the Spell & Trap Zone it came from */
                s32 index = -1;

                for (i = ZONE_SPELL_TRAP; i < ZONE_FIELD; i++)
                    if (DUEL_FIELD->select.field[LOCATION_PLAYER(location)][i] == location)
                        index = i - ZONE_SPELL_TRAP;
                if (index == -1) SendCardToGraveyard(location, DESTROYED_BY(SIDE_OF(location)), location);
                else
                    ActionMoveCard(location,
                                   CARD_PLACE(LOCATION_PLAYER(location), ZONE_SPELL_TRAP, index, 0, 0));
                break;
            }
            case CARD_RED_GADGET_STRONGHOLD:
                SendCardToGraveyard(location, DESTROYED_BY(SIDE_OF(location)), location);
                break;
            case CARD_KOZAKY: {
                s32 zone;
                s32 no_kozaky = 1;

                DESTROY_GIANT_KOZAKYS(i, zone, location)
                break;
            }
        }
        ALLOW_UNION_EFFECT(location);
        UseOncePerTurnEffect(location);
        ALLOW_UNION_EFFECT(location);
        return 0;
    }
    if (activate_flip_effect && IsFlipEffectMonster(LOCATION_CARD(location).card) &&
        !CountCardInZones(CARD_ROYAL_COMMAND, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                          STATE_ACTIVE, 1)) {
        TRIGGER_POSITION_CHANGE(location);
        return 1;
    }
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_ORD_5373:
        case CARD_ORD_5379:
        case CARD_DARK_DUST_SPIRIT:
        case CARD_TSUKUYOMI:
        case CARD_OJAMA_KING:
            TRIGGER_POSITION_CHANGE(location);
            return 1;
        case CARD_EXODIA_NECROSS: {
            s32 found = 0;

            for (zone = 0; zone < Duelist[SIDE_OF(location)].graveyard_count; zone++) {
                s32 other = Duelist[SIDE_OF(location)].graveyard[zone];

                if (other != location) switch (card_number_to_id[LOCATION_CARD(other).card]) {
                        EXODIA_PIECE_MARK_CASES(found)
                    }
            }
            if (found != EXODIA_PIECE_ALL) /* the side of the wrong card: a player is no location */
                SendCardToGraveyard(location,
                                    CARD_MOVE_BY(SIDE_OF(player)) | CARD_MOVE_BY_ITSELF |
                                        CARD_DESTINATION_GRAVEYARD,
                                    location);
            break;
        }
        case CARD_GIANT_KOZAKY: {
            s32 side;
            s32 no_kozaky = 1;

            DESTROY_GIANT_KOZAKYS(side, zone, location)
            break;
        }
    }
    return 0;
}
