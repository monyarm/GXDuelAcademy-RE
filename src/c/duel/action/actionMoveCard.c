#include "global.h"
#include "structs/CardStats.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 CanActivateOnEvent(u32 player, u32 location, u16 event);
s32 CountCardInEffect(u32 player, enum CardId card, s32 exclude);
s32 GetFieldSpellLocation(void);
u16 TestCardFlag(u32 player, u32 slot, u32 flag);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
s32 TryTriggerCardEffect(u32 trigger, u32 value);
void TriggerCardEffectEvent(u32 player, u32 event, u32 cards);
void QueueActionParams(enum Action action, u32 a, u32 b);
void QueueHighlightCard(u32 player, u32 location);
void InflictDamage(u32 player, u32 amount);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u16 by);
void QueueShowSummonFromHand(u32 player, u32 location);
s32 CountCardInZones(enum CardId, s32, u16, enum ZoneMask, enum CardStateMask, s32);
s32 FindCardInZones(enum CardId card, s32 except, u16 players, enum ZoneMask zones, enum CardStateMask states,
                    s32 first_only, u8 *location);
s32 GetCardLocationAtSlot(u32 player, enum Zone zone, s32 slot);

#define NUMBER(location)         card_number_to_id[LOCATION_CARD(location).card]
#define FIELD_CARD(player, zone) DUEL_FIELD->select.field[player][zone]
#define IS_CARD(location)        (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)))

#define CONTROLLER(location) LOCATION_PLAYER(LOCATION_CARD(location).zone)
#define FACE_UP_IN_EFFECT    (STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT)

/* Ojama King, Ground Collapse: frees the Monster Zones the card blocks when it leaves its zone `home` or is
   turned face-down there */
#define FREE_BLOCKED_ZONES(home)                                                                      \
    {                                                                                                 \
        s32 i;                                                                                        \
                                                                                                      \
        triggered = 0; /* here: whether it stops blocking them */                                     \
        if (LOCATION_CARD(location).face_up && zone == home) triggered = to_zone != zone;             \
        if (LOCATION_CARD(location).face_up && zone == home && to_zone == home && !to_face_up)        \
            triggered = 1;                                                                            \
        if (triggered) {                                                                              \
            for (i = 0; i < LOCATION_CARD(location).linked_by_count; i++) {                           \
                s32 kind = HIGH_BYTE(LOCATION_CARD(location).linked_by[i]);                           \
                u8 blocked = LOW_BYTE(LOCATION_CARD(location).linked_by[i]);                          \
                                                                                                      \
                if (kind == CARD_LINK_WHILE_ON_FIELD)                                                 \
                    QueueActionParams(PLAYER_ACTION(CONTROLLER(location), ACTION_BLOCK_MONSTER_ZONE), \
                                      blocked, 0);                                                    \
            }                                                                                         \
            QueueActionParam(PLAYER_ACTION(CONTROLLER(location), ACTION_CLEAR_LINKED_BY), location);  \
        }                                                                                             \
    }

/* the event of the card's being sent to the Graveyard; its value is where the card was */
#define ORIGIN_PLACE (LOCATION_CARD(location).zone << 8 | location)
#define TRIGGER_SENT(player)                                                                     \
    TryTriggerCardEffect(                                                                        \
        EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD, ORIGIN_GRAVEYARD, location), \
        HALVES(ORIGIN_PLACE, ORIGIN_PLACE))
#define IS_NEGATED()   TestCardFlag(player, slot, CARD_FLAG_NEGATED)
#define CAN_ACTIVATE() CanActivateOnEvent(player, location, CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD)
/* the card's zone: on the field, but not the Field Zone */
#define FROM_FIELD_CASES  \
    case ZONE_MONSTER:    \
    case ZONE_SPELL_TRAP: \
    case ZONE_NONE:

/* Mokey Mokey King leaves the field */
#define TRIGGER_MOKEY_MOKEY_KING()                                 \
    switch ((s32)to_zone) {                                        \
        case ZONE_MONSTER:                                         \
        case ZONE_SPELL_TRAP:                                      \
        case ZONE_FIELD:                                           \
            break;                                                 \
        default:                                                   \
            if (TRIGGER_SENT(CONTROLLER(location))) triggered = 1; \
    }

/* queues a card's move with what the move sets off: effects of the card itself and of cards that wait for it */
void ActionMoveCard(u8 location, u16 place) {
    s32 player = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);
    s32 card = LOCATION_CARD(location).card;
    s32 controller = LOCATION_PLAYER(LOCATION_CARD(location).zone);
    s32 zone = PLACE_ZONE(LOCATION_CARD(location).zone);
    s32 face_up = LOCATION_CARD(location).face_up;
    s32 to_player = PLACED_PLAYER(place);
    u32 to_zone = PLACED_ZONE(place);
    s32 to_face_up = PLACED_FACE_UP(place);
    s32 triggered;
    s32 i, k;

    if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
        QueueActionParams(ACTION_MOVE_CARD, location, place);
        return;
    }
    if ((to_zone == ZONE_DECK || to_zone == ZONE_HAND) && IsFusionMonster(card)) {
        to_zone = ZONE_FUSION_DECK;
        place = CARD_PLACE(to_player, to_zone, 0, 0, 0);
    }
    switch (NUMBER(location)) {
        case CARD_OJAMA_KING:
            FREE_BLOCKED_ZONES(ZONE_MONSTER)
            break;
        case CARD_GROUND_COLLAPSE:
            FREE_BLOCKED_ZONES(ZONE_SPELL_TRAP)
            break;
    }
    QueueActionParams(ACTION_MOVE_CARD, location, place);
    triggered = 0;
    switch (zone) {
        case ZONE_SPELL_TRAP:
            if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL &&
                CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_EQUIP) {
                u8 at = LOCATION_NONE;
                s32 count = FindCardInZones(CARD_MORALE_BOOST, LOCATION_NONE, PLAYER_MASK_BOTH,
                                            ZONE_MASK_SPELL_TRAP, FACE_UP_IN_EFFECT, 0, &at);

                if (count > 0 && at != LOCATION_NONE) {
                    QueueHighlightCard(player, at);
                    InflictDamage(player, count * 1000);
                }
            }
            switch (NUMBER(location)) {
                case CARD_CATHEDRAL_OF_NOBLES:
                    if (!CountCardInZones(CARD_CATHEDRAL_OF_NOBLES, location, PLAYER_MASK(controller),
                                          ZONE_MASK_SPELL_TRAP, FACE_UP_IN_EFFECT, 1))
                        for (i = 0; i < 5; i++) {
                            s32 other = FIELD_CARD(controller, i);

                            if (IS_CARD(other) && LOCATION_CARD(other).face_up) switch (NUMBER(other)) {
                                    case CARD_MYSTICAL_BEAST_SERKET:
                                        SendCardToGraveyard(
                                            other, CARD_MOVE_BY_ITSELF | CARD_DESTINATION_GRAVEYARD, other);
                                }
                        }
                    break;
                case CARD_MOKEY_MOKEY_KING:
                    TRIGGER_MOKEY_MOKEY_KING();
                    break;
            }
            break;
        case ZONE_FIELD:
            if (face_up && location == GetFieldSpellLocation())
                QueueActionParam(ACTION_CHANGE_FIELD, LOCATION_NONE);
            break;
        case ZONE_MONSTER:
            if (NUMBER(location) == CARD_MOKEY_MOKEY_KING) TRIGGER_MOKEY_MOKEY_KING();
            break;
    }
    switch (to_zone) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            break;
        case ZONE_HAND:
            if (zone == ZONE_MONSTER && to_player == player) {
                s32 i;
                for (i = 0; i < 2; i++) {
                    s32 who;
                    s32 count;
                    if (i) who = to_player;
                    else who = OPPONENT(to_player);
                    count = CountCardInEffect(who, CARD_SPRING_OF_REBIRTH, LOCATION_NONE);

                    if (count > 0) {
                        for (k = 0; k < 5; k++) {
                            /* `i`, the original's mistake: always the same zone */
                            s32 spring = GetCardLocationAtSlot(who, ZONE_SPELL_TRAP, i);

                            if (spring != LOCATION_NONE && NUMBER(spring) == CARD_SPRING_OF_REBIRTH) {
                                QueueShowSummonFromHand(who, spring);
                                break;
                            }
                        }
                        GainLifePoints(who, count * 500);
                    }
                }
            }
            break;
        case ZONE_GRAVEYARD:
            switch (card_number_to_id[card]) {
                case CARD_SANGAN:
                case CARD_WITCH_OF_THE_BLACK_FOREST:
                    switch (zone) {
                        FROM_FIELD_CASES
                        if (TRIGGER_SENT(player)) {
                            triggered = 1;
                            return;
                        }
                    }
                    break;
                case CARD_AXE_OF_DESPAIR:
                case CARD_HORN_OF_LIGHT:
                case CARD_HORN_OF_THE_UNICORN:
                case CARD_MALEVOLENT_NUZZLER:
                    if (!TestCardFlagAt(location, CARD_FLAG_NEGATED) && zone == ZONE_SPELL_TRAP &&
                        TRIGGER_SENT(player)) {
                        triggered = 1;
                        return;
                    }
                    break;
                case CARD_BLACK_PENDANT:
                    switch (zone) {
                        FROM_FIELD_CASES
                        if (!IS_NEGATED()) {
                            QueueShowSummonFromHand(controller, location);
                            InflictDamage(OPPONENT(controller), 500);
                        }
                    }
                    break;
                case CARD_ORD_4468:
                    if (!IS_NEGATED() && TestCardFlag(player, slot, CARD_FLAG_ONCE_PER_TURN_EFFECT))
                        switch (zone) {
                            FROM_FIELD_CASES
                            TRIGGER_SENT(player);
                            return;
                        }
                    break;
                case CARD_SKULL_MARK_LADYBUG:
                case CARD_BURNING_ALGAE:
                    if (zone != ZONE_GRAVEYARD) {
                        TRIGGER_SENT(player);
                        return;
                    }
                    break;
                case CARD_PINCH_HOPPER:
                    switch (zone) {
                        FROM_FIELD_CASES
                        if (controller == to_player && CAN_ACTIVATE()) {
                            TRIGGER_SENT(player);
                            return;
                        }
                    }
                    break;
                case CARD_ORD_4923:
                    if (TestCardFlag(player, slot, CARD_FLAG_ONCE_PER_TURN_EFFECT) &&
                        zone != ZONE_GRAVEYARD && CAN_ACTIVATE()) {
                        TRIGGER_SENT(player);
                        return;
                    }
                    break;
                case CARD_DARK_MAGICIANS_TOME_OF_BLACK_MAGIC:
                    switch (zone) {
                        FROM_FIELD_CASES
                        if (!IS_NEGATED()) {
                            QueueShowSummonFromHand(controller, location);
                            GainLifePoints(controller, 1000);
                        }
                    }
                    break;
                case CARD_FUHMA_SHURIKEN:
                    switch (zone) {
                        FROM_FIELD_CASES
                        if (!IS_NEGATED()) {
                            QueueShowSummonFromHand(controller, location);
                            InflictDamage(OPPONENT(controller), 700);
                        }
                    }
                    break;
                case CARD_7:
                    switch (zone) {
                        FROM_FIELD_CASES
                        if (!IS_NEGATED()) {
                            QueueShowSummonFromHand(controller, location);
                            GainLifePoints(controller, 700);
                        }
                    }
                    break;
                case CARD_PETEN_THE_DARK_CLOWN:
                    if (CAN_ACTIVATE()) {
                        TRIGGER_SENT(player);
                        return;
                    }
                    break;
                case CARD_POISON_DRAW_FROG:
                    switch (zone) {
                        case ZONE_MONSTER:
                        case ZONE_NONE:
                            if (LOCATION_CARD(location).face_up) {
                                TRIGGER_SENT(player);
                                return;
                            }
                    }
                    break;
                case CARD_COCKROACH_KNIGHT:
                case CARD_SWORD_OF_DEEP_SEATED:
                case CARD_OUTSTANDING_DOG_MARRON:
                    if (zone != ZONE_REMOVED) TRIGGER_SENT(player);
                    break;
                case CARD_ORD_6042:
                case CARD_ROC_FROM_THE_VALLEY_OF_HAZE:
                    if (zone == ZONE_HAND) {
                        TRIGGER_SENT(player);
                        triggered = 1;
                    }
                    break;
            }
            if (!triggered && CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(location).card])) switch (zone) {
                    FROM_FIELD_CASES
                    TriggerCardEffectEvent(player, CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD,
                                           HALVES(ORIGIN_PLACE, ORIGIN_PLACE));
                }
            break;
    }
}
