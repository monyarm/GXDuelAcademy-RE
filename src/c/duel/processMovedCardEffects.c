#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "card_predicates/exodia_piece_cases.inc"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u16 by);
void QueueUnlinkCardAction(u16 location, u32 source);
s32 ListCardsLinkedTo(u32 location, u8 *linked);
s32 GetToonClass(u16 card);
u16 IsCardMoveQueued(u32 location);

#define NUMBER(location)         card_number_to_id[LOCATION_CARD(location).card]
#define NUMBER_U8(location)      card_number_to_id[LOCATION_U8_CARD(location).card]
#define FIELD_CARD(player, zone) DUEL_FIELD->select.field[player][zone]
#define SIDE_OF(location)        LOCATION_PLAYER(LOCATION_CARD(location).zone)
#define IS_CARD(location)        (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)))
/* bits of ActionQueue.move_flags: it is destroyed, or destroys itself; and where it goes (CARD_DESTINATION_*) */
#define DESTROYED       (CARD_MOVE_BY_ITSELF | CARD_MOVE_DESTROYED)
#define ANY_DESTINATION 0x3F

/* the player's face-up cards of the given kinds in the zones from `first` to `last` go where `destination` says */
#define SEND_CARDS(first, last, destination, cases)                                                        \
    for (k = first; k <= last; k++) {                                                                      \
        s32 other = FIELD_CARD(SIDE_OF(location), k);                                                      \
                                                                                                           \
        if (IS_CARD(other)) switch (NUMBER(other)) {                                                       \
                cases if (LOCATION_CARD(other).face_up) SendCardToGraveyard(other, destination, location); \
            }                                                                                              \
    }
/* the same for the other cards of a set in the Spell & Trap Zones, when one of them leaves these zones */
#define SEND_SET(cases)                                                                    \
    switch (PLACE_ZONE(LOCATION_CARD(location).zone)) {                                    \
        case ZONE_SPELL_TRAP:                                                              \
        case ZONE_FIELD:                                                                   \
            SEND_CARDS(ZONE_SPELL_TRAP, ZONE_FIELD - 1, CARD_DESTINATION_GRAVEYARD, cases) \
    }
#define DESTINY_BOARD_CASES     \
    case CARD_DESTINY_BOARD:    \
    case CARD_SPIRIT_MESSAGE_I: \
    case CARD_SPIRIT_MESSAGE_N: \
    case CARD_SPIRIT_MESSAGE_A: \
    case CARD_SPIRIT_MESSAGE_L:
#define SARCOPHAGUS_CASES             \
    case CARD_THE_THIRD_SARCOPHAGUS:  \
    case CARD_THE_SECOND_SARCOPHAGUS: \
    case CARD_THE_FIRST_SARCOPHAGUS:
#define SPHINX_CASES        \
    case CARD_ANDRO_SPHINX: \
    case CARD_SPHINX_TELEIA:

/* what other cards do because of the queued card moves, before the moves are carried out: linked cards and
   sets of cards go along, and with a Banisher of the Light everything is banished */
void ProcessMovedCardEffects(void) {
    s32 i, j, k, applies; /* whether the effect of (Giant) Kozaky or Banisher of the Light applies */

    for (i = 0; i < ActionQueue.move_count; i++) {
        s32 location = ActionQueue.moved_cards[i];
        u16 flags = ActionQueue.move_flags[i];

        switch (PLACE_ZONE(LOCATION_CARD(location).zone)) {
            case ZONE_MONSTER:
                for (j = 0; j < LOCATION_CARD(location).linked_by_count; j++) {
                    u16 linked = LOW_BYTE(LOCATION_CARD(location).linked_by[j]);
                    s32 kind = HIGH_BYTE(LOCATION_CARD(location).linked_by[j]);
                    s32 destroyed = 0;
                    s32 unlinked = 0;

                    switch (kind) {
                        case CARD_LINK_EQUIP:
                        case CARD_LINK_UNION:
                        case CARD_LINK_ABSORBED:
                        case CARD_LINK_UNK_8:
                            destroyed = 1;
                            break;
                        case CARD_LINK_WHILE_ON_FIELD:
                            switch (NUMBER(linked)) {
                                case CARD_SPELLBINDING_CIRCLE:
                                case CARD_CALL_OF_THE_HAUNTED:
                                case CARD_SOUL_RESURRECTION:
                                case CARD_NINJITSU_ART_OF_DECOY:
                                    if (!(flags & DESTROYED)) {
                                        unlinked = 1;
                                        break;
                                    }
                                case CARD_SHADOW_SPELL:
                                case CARD_NIGHTMARE_WHEEL:
                                    if (!TestCardFlagAt(linked, CARD_FLAG_NEGATED)) destroyed = 1;
                                    break;
                                case CARD_GRADIUS_OPTION:
                                    destroyed = LOCATION_CARD(linked).face_up;
                                    break;
                            }
                            break;
                    }
                    if (destroyed)
                        SendCardToGraveyard(linked, CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                            LOCATION_NONE);
                    else if (unlinked) QueueUnlinkCardAction(linked, location);
                }
                break;
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD: {
                u8 linked[16];
                s32 count = ListCardsLinkedTo(location, linked);

                for (k = 0; k < count; k++) switch (NUMBER(linked[k])) {
                        case CARD_MASK_OF_DISPEL:
                            SendCardToGraveyard(linked[k], CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                                linked[k]);
                            break;
                    }
                if (LOCATION_CARD(location).link_target != LOCATION_NONE) {
                    u16 target = LOCATION_CARD(location).link_target;

                    switch (NUMBER(location)) {
                        case CARD_PREMATURE_BURIAL:
                            if (flags & DESTROYED && !TestCardFlagAt(location, CARD_FLAG_NEGATED))
                                SendCardToGraveyard(target, CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                                    location);
                            break;
                        case CARD_FULFILLMENT_OF_THE_CONTRACT:
                        case CARD_RE_FUSION:
                            if (flags & DESTROYED && !TestCardFlagAt(location, CARD_FLAG_NEGATED))
                                SendCardToGraveyard(target, CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED,
                                                    location);
                            break;
                        case CARD_CALL_OF_THE_HAUNTED:
                        case CARD_AUTONOMOUS_ACTION_UNIT:
                        case CARD_NINJITSU_ART_OF_TRANSFORMATION:
                        case CARD_SOUL_RESURRECTION:
                            if (flags & ANY_DESTINATION && !TestCardFlagAt(location, CARD_FLAG_NEGATED) &&
                                target != LOCATION_NONE &&
                                PLACE_ZONE(LOCATION_CARD(target).zone) == ZONE_MONSTER)
                                SendCardToGraveyard(target, CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                                    location);
                            break;
                        case CARD_BIG_BANG_SHOT:
                            if (flags & ANY_DESTINATION && !TestCardFlagAt(location, CARD_FLAG_NEGATED))
                                SendCardToGraveyard(target, CARD_DESTINATION_REMOVED, location);
                            break;
                    }
                }
                break;
            }
        }
    }
    for (i = 0; i < ActionQueue.move_count; i++) {
        s32 location = ActionQueue.moved_cards[i];

        if (NUMBER(location) == CARD_DARK_MAGICIAN_OF_CHAOS) {
            switch (PLACE_ZONE(LOCATION_CARD(ActionQueue.moved_cards[i]).zone)) {
                case ZONE_MONSTER:
                case ZONE_SPELL_TRAP:
                case ZONE_FIELD:
                case ZONE_NONE:
                    if (LOCATION_CARD(ActionQueue.moved_cards[i]).face_up && ActionQueue.move_flags[i])
                        ActionQueue.move_flags[i] =
                            (ActionQueue.move_flags[i] & ~ANY_DESTINATION) | CARD_DESTINATION_REMOVED;
            }
        }
        switch (PLACE_ZONE(LOCATION_CARD(location).zone)) {
            case ZONE_MONSTER:
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
                switch (NUMBER(location)) {
                    case CARD_TOON_WORLD:
                        if (!TestCardFlagAt(location, CARD_FLAG_IN_CHAIN) ||
                            !TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
                            for (k = 0; k < 2; k++)
                                for (j = 0; j < 5; j++) {
                                    u8 other = FIELD_CARD(k, j);

                                    if (IS_CARD(other) && LOCATION_U8_CARD(other).face_up &&
                                        GetToonClass(LOCATION_U8_CARD(other).card) > 0)
                                        SendCardToGraveyard(other,
                                                            CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                                            location);
                                }
                        }
                        break;
                        DESTINY_BOARD_CASES
                        SEND_SET(DESTINY_BOARD_CASES)
                        break;
                        SARCOPHAGUS_CASES
                        SEND_SET(SARCOPHAGUS_CASES)
                        break;
                    case CARD_PYRAMID_OF_LIGHT:
                        if (LOCATION_CARD(location).face_up)
                            SEND_CARDS(0, 4, CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED, SPHINX_CASES)
                        break;
                    case CARD_KOZAKY: {
                        applies = 1;

                        for (j = 0; j < 2 && applies; j++)
                            for (k = 0; k < 5 && applies; k++) {
                                u8 other = FIELD_CARD(j, k);

                                if (IS_CARD(other) && other != location && LOCATION_U8_CARD(other).face_up)
                                    switch (NUMBER_U8(other)) {
                                        case CARD_KOZAKY:
                                            applies = 0;
                                    }
                            }
                        /* `i` again, the original's mistake: the outer loop goes on from the wrong card */
                        if (applies)
                            for (i = 0; i < 2; i++)
                                for (j = 0; j < 5; j++) {
                                    s32 other = FIELD_CARD(i, j);

                                    if (IS_CARD(other) && LOCATION_CARD(other).face_up)
                                        switch (NUMBER(other)) {
                                            case CARD_GIANT_KOZAKY:
                                                SendCardToGraveyard(other,
                                                                    CARD_MOVE_BY_ITSELF |
                                                                        CARD_MOVE_DESTROYED |
                                                                        CARD_DESTINATION_GRAVEYARD |
                                                                        CARD_MOVE_BY(SIDE_OF(other)),
                                                                    other);
                                        }
                                }
                        break;
                    }
                }
                break;
            case ZONE_GRAVEYARD:
                switch (NUMBER(location)) {
                    EXODIA_PIECE_CASES {
                        s32 found = 0;
                        s32 other;

                        for (j = 0; j < Duelist[SIDE_OF(location)].graveyard_count; j++) {
                            s32 other = Duelist[SIDE_OF(location)].graveyard[j];

                            if (other != location) switch (NUMBER(other)) {
                                    EXODIA_PIECE_MARK_CASES(found)
                                }
                        }
                        if (found != EXODIA_PIECE_ALL)
                            for (i = 0; i < 5; i++) {
                                /* the player of an unset `other`, and `i` again: the original's mistakes */
                                other = FIELD_CARD(SIDE_OF(other), i);
                                if (IS_CARD(other) && LOCATION_CARD(other).face_up) switch (NUMBER(other)) {
                                        case CARD_EXODIA_NECROSS:
                                            SendCardToGraveyard(other,
                                                                CARD_MOVE_BY_ITSELF |
                                                                    CARD_DESTINATION_GRAVEYARD |
                                                                    CARD_MOVE_BY(SIDE_OF(other)),
                                                                other);
                                    }
                            }
                    }
                }
                break;
        }
    }
    applies = 0;
    for (i = 0; i < 2 && !applies; i++)
        for (j = 0; j < 5 && !applies; j++) {
            u8 other = FIELD_CARD(i, j);

            if (IS_CARD(other) && LOCATION_U8_CARD(other).face_up &&
                NUMBER_U8(other) == CARD_BANISHER_OF_THE_LIGHT && !IsCardMoveQueued(other))
                applies = 1;
        }
    if (applies)
        for (i = 0; i < ActionQueue.move_count; i++) {
            u16 flags = ActionQueue.move_flags[i];
            if (flags & CARD_DESTINATION_GRAVEYARD)
                ActionQueue.move_flags[i] = (flags & ~CARD_DESTINATION_GRAVEYARD) | CARD_DESTINATION_REMOVED;
        }
}
