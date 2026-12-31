#ifndef GAME_DUEL_H
#define GAME_DUEL_H

#include "card_frames.h"
#include "structs/CardListParams.h"

/* the other duelist (players are 0 and 1) */
#define OPPONENT(player) (1 - (player))
/* the same as an exclusive or, in u16: the few functions that compute it that way */
static inline u16 OtherPlayer(u16 player) {
    return player ^ 1;
}

/* no card location (a location is player << 7 | index into Duelist.cards) */
#define LOCATION_NONE             255
#define LOCATION_PLAYER_BIT       0x80
#define LOCATION_PLAYER(location) (((location) & LOCATION_PLAYER_BIT) >> 7)
/* the same place on the side of another player */
#define LOCATION_WITH_PLAYER(location, player) \
    ((location) != LOCATION_NONE ? (player) << 7 | ((location) & 0x7F) : LOCATION_NONE)
/* the location as the other GBA counts the players: its player is the opponent there */
#define LOCATION_SWAP_PLAYER(location) LOCATION_WITH_PLAYER(location, LOCATION_PLAYER(location) ^ 1)
#define LOCATION_SLOT(location)        ((location) & 0x7F)
#define LOCATION_CARD(location)        (Duelist[LOCATION_PLAYER(location)].cards[LOCATION_SLOT(location)])
#define LOCATION(player, slot)         (((player) & 1) << 7 | (slot) & 0x7F)
/* of an entry of DuelCard.linked_by */
/* DuelCard.link_kind and the high byte of linked_by: the low four bits, a value of the effect above them. How long the
   link lasts, and what GetCurrentStats does with it */
enum CardLink
{
    CARD_LINK_EQUIP = 1, /* an Equip Card */
    CARD_LINK_UNION = 2, /* a monster in the Spell & Trap Zone that equips another */
    CARD_LINK_WHILE_ON_FIELD = 3,
    CARD_LINK_THIS_TURN = 4,
    CARD_LINK_ABSORBED = 6, /* the monster Relinquished or another such monster took */
    CARD_LINK_UNK_7 = 7,
    CARD_LINK_UNK_8 = 8,     /* the linked card is destroyed when the other leaves the field */
    CARD_LINK_ATK_GAIN = 9,  /* cut card 5009: an amount of ATK takes the place of the card */
    CARD_LINK_FOR_GOOD = 10, /* Slate Warrior */
    /* a monster with itself, once for each monster it has destroyed in battle */
    CARD_LINK_SERKET_GAIN = 11,
    CARD_LINK_ZOMBYRA_LOSS = 12,
    CARD_LINK_UNTIL_NEXT_TURN_ENDS = 13, /* the opponent's next turn: Bazoo the Soul-Eater */
    CARD_LINK_UNK_14 = 14,
    CARD_LINK_POWER_BOND = 15,
};
#define LINK_KIND(entry) ((u8)((entry) >> 8) & 15)
/* a DuelCard.zone value: the player in bit 7, enum Zone below */
#define PLAYER_ZONE(player, zone) (((player) << 7) & 0x80 | (zone))
/* the same for a location held in a u8, where the code shifts bit 7 down without masking it */
#define LOCATION_U8_PLAYER(location) ((location) >> 7)
#define LOCATION_U8_CARD(location)   (Duelist[LOCATION_U8_PLAYER(location)].cards[LOCATION_SLOT(location)])

/* a card in the value of an event: where it is among all cards, and its zone */
static inline u16 LocationAndZone(u8 location, u8 zone) {
    return HALFWORD(location, zone);
}

/* a place on the duel field: enum Zone in the low bits, the player in bit 7, the slot or the place in the pile above */
#define FIELD_PLACE(player, zone, index) ((index) << 8 | (player) << 7 | (zone))
/* the same put together from the player on: the compiler keeps the order */
#define PLACE(player, zone, index) ((player) << 7 | (zone) | (index) << 8)
#define PLACE_PLAYER(place)        ((u8)((place) & LOCATION_PLAYER_BIT) >> 7)
#define PLACE_ZONE(place)          ((place) & 0x7F)
#define PLACE_INDEX(place)         ((place) >> 8)
/* the index in its zone of a card (struct DuelCard) */
#define ZONE_INDEX(card) ((card).zone_index & 0x7F)
/* a longer hand scrolls */
#define HAND_CARDS_SHOWN 10

/* what PlaceToCursor returns */
#define CURSOR_ROW(cursor)    ((cursor) >> 8)
#define CURSOR_COLUMN(cursor) ((u8)(cursor))

/* Searches for given cards: a loop header, followed by the body of a switch on each card's id,
   SWITCH_CARDS_IN_PILE(i, player, hand) { case CARD_X: return 1; }
   pile is hand, deck, graveyard, ...; <KEY>_MARK_CASES(found) of card_predicates/<key>_cases.inc finds sets of cards */
#define SWITCH_CARDS_IN_PILE(i, player, pile)          \
    for (i = 0; i < Duelist[player].pile##_count; i++) \
        switch (card_number_to_id[LOCATION_CARD(Duelist[player].pile[i]).card])
/* the same, with each card's location in the u8 `location` for the body to use */
#define SWITCH_LOCATIONS_IN_PILE(i, location, player, pile) \
    for (i = 0; i < Duelist[player].pile##_count; i++)      \
        switch (location = Duelist[player].pile[i], card_number_to_id[LOCATION_U8_CARD(location).card])
/* the same for the cards (not Tokens) in the zones first..last of a player's field (structs/DuelField.h); _IF looks
   only at those that meet a condition on `location` */
#define SWITCH_CARDS_IN_ZONES_IF(i, location, player, first, last, condition)    \
    for (i = first; i <= last; i++)                                              \
        if ((location = DUEL_FIELD->select.field[player][i]) != LOCATION_NONE && \
            !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)) && (condition))          \
            switch (card_number_to_id[LOCATION_U8_CARD(location).card])
#define SWITCH_CARDS_IN_ZONES(i, location, player, first, last) \
    SWITCH_CARDS_IN_ZONES_IF(i, location, player, first, last, 1)

/* slots 100..126 of Duelist.cards hold Tokens: their card field counts from 1 into token_records */
#define TOKEN_SLOT_FIRST    100
#define TOKEN_SLOT_COUNT    27
#define IS_TOKEN_SLOT(slot) ((slot) >= TOKEN_SLOT_FIRST && (slot) < TOKEN_SLOT_FIRST + TOKEN_SLOT_COUNT)
/* the same where the code does not narrow the slot to its type before the test */
#define IS_TOKEN_SLOT_U32(slot) ((slot) - TOKEN_SLOT_FIRST <= TOKEN_SLOT_COUNT - 1u)

/* in a CanTarget function: no Token can be the target */
#define REFUSE_TOKEN(location)                                \
    do {                                                      \
        if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) return 0; \
    } while (0)

/* a step of a handler that summons EffectContext.handler_counter Tokens one by one: to the label next after each */
#define SUMMON_NEXT_TOKEN(summon)                               \
    do {                                                        \
        if (EffectContext.handler_counter && summon) goto next; \
    } while (0)

/* players as a bit mask (bit = player): FindCardInZones and friends */
#define PLAYER_MASK(player) MASK_BIT(player)
#define PLAYER_MASK_BOTH    3

/* the destination bits of SendCardToGraveyard's flags (the low bits of its u16; the
   source card's race adds 0x1000/0x2000 and callers use the high bits for their own
   reasons); ProcessCardActions moves the card to the zone named here */
enum CardDestination
{
    CARD_DESTINATION_GRAVEYARD = 1,
    CARD_DESTINATION_REMOVED = 2,
    CARD_DESTINATION_HAND = 4,
    CARD_DESTINATION_DECK_TOP = 16,
    CARD_DESTINATION_DECK_BOTTOM = 32,
};
typedef enum CardDestination CardDestination16 __attribute__((mode(HI)));

/* extra low bits of SendCardToGraveyard's flags (combined with CardDestination) */
enum CardMoveFlag
{
    CARD_MOVE_TRIBUTED = 0x80, /* TributeCard */
    CARD_MOVE_FUSION_MATERIAL = 0x100,
    CARD_MOVE_DESTROYED = 0x40, /* a destruction: DestroyCard and effects that destroy then move */
    CARD_MOVE_RESOLVED = 0x200, /* the card of a chain link that has taken effect */
    CARD_MOVE_IN_BATTLE = 0x800,
    CARD_MOVE_SOURCE_SPELL = 0x1000, /* added by SendCardToGraveyard for a source that is a Spell */
    CARD_MOVE_SOURCE_TRAP = 0x2000,  /* the same for a Trap */
    CARD_MOVE_BY_ITSELF = 0x4000,    /* its own text destroys it: Exodia Necross, Mystical Beast Serket */
};

/* the top bit of the same flags: the player who moves the card */
#define CARD_MOVE_BY(player) ((player) << 15)

/* the frame that is none of a card (enum CardFrame): the mark of a zone that cannot be used (DrawClosedZone) */
#define CARD_FRAME_CLOSED_ZONE 6
/* the OBJ palette with the colors of a card frame */
#define FRAME_OBJ_PALETTE(frame) ((frame) == CARD_FRAME_TOKEN ? 0 : ((frame) & 15) + 1)

/* the zones of a duelist's field and piles (DuelCard.zone); the field zones are slot ranges
   of TargetSelect: monsters 0..4, Spell/Trap 5..9, field 10 */
enum Zone
{
    ZONE_MONSTER = 0,
    ZONE_SPELL_TRAP = 5,
    ZONE_FIELD = 10,
    ZONE_FUSION_DECK = 11,
    ZONE_DECK = 12,
    ZONE_GRAVEYARD = 13,
    ZONE_REMOVED = 14,
    ZONE_HAND = 15,
    ZONE_NONE = 17,
};
typedef enum Zone Zone16 __attribute__((mode(HI)));

/* zones as a bit mask (bit = the zone's first slot): FindCardInZones */
enum ZoneMask
{
    ZONE_MASK_MONSTER = MASK_BIT(ZONE_MONSTER),
    ZONE_MASK_SPELL_TRAP = MASK_BIT(ZONE_SPELL_TRAP),
    ZONE_MASK_FIELD = MASK_BIT(ZONE_FIELD),
};
typedef enum ZoneMask ZoneMask16 __attribute__((mode(HI)));

/* a card's state as a bit mask (CardMatchesFilter's filter: a card passes when the bits of its face and
   battle position are set) */
enum CardStateMask
{
    STATE_FACE_DOWN = MASK_BIT(0),
    STATE_FACE_UP = MASK_BIT(1),
    STATE_ATTACK = MASK_BIT(2),
    STATE_DEFENSE = MASK_BIT(3),
    STATE_IN_EFFECT = MASK_BIT(8), /* activated and not negated */
    /* its effect counts: face-up, in either battle position (a Spell or Trap has none), not negated */
    STATE_ACTIVE = STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT,
};
typedef enum CardStateMask CardStateMask16 __attribute__((mode(HI)));

/* the cards PickFieldLocation lets the player point at (tested by LocationMatchesPickMask): a monster
   needs its face and its battle position set, so PICK_MONSTER is any of them */
enum PickMask
{
    PICK_HAND = MASK_BIT(0),
    PICK_FACE_DOWN_SPELL_TRAP = MASK_BIT(1),
    PICK_FACE_UP_SPELL = MASK_BIT(2),
    PICK_FACE_UP_TRAP = MASK_BIT(3),
    PICK_FACE_DOWN = MASK_BIT(4),
    PICK_FACE_UP = MASK_BIT(5),
    PICK_ATTACK = MASK_BIT(6),
    PICK_DEFENSE = MASK_BIT(7),
    PICK_FACE_UP_SPELL_TRAP = PICK_FACE_UP_SPELL | PICK_FACE_UP_TRAP,
    PICK_SPELL_TRAP = PICK_FACE_DOWN_SPELL_TRAP | PICK_FACE_UP_SPELL_TRAP,
    PICK_FACE_DOWN_MONSTER = PICK_FACE_DOWN | PICK_ATTACK | PICK_DEFENSE,
    PICK_FACE_UP_MONSTER = PICK_FACE_UP | PICK_ATTACK | PICK_DEFENSE,
    PICK_MONSTER = PICK_FACE_DOWN | PICK_FACE_UP_MONSTER,
    PICK_FIELD = PICK_MONSTER | PICK_SPELL_TRAP,
};
/* the same cards of the opponent, or of both players */
#define PICK_OPPONENT(mask) ((mask) << 16)
#define PICK_BOTH(mask)     ((mask) | PICK_OPPONENT(mask))

/* an action queue id (QueueAction / QueueActionParam / QueueActionParams, run by RunAction);
   ACTION_PLAYER_1 tags it with player 1. */
#define ACTION_PLAYER_1 0x8000
/* a number or a text as two of the halfwords an action takes */
#define WORD_PARAMS(value)            (u16)(u32)(value), (u32)(value) >> 16
#define PLAYER_ACTION(player, action) ((player) ? ACTION_PLAYER_1 | (action) : (action))
enum Action
{
    ACTION_REFRESH_SELECTED_CARD =
        1,                /* ActionRefreshSelectedCard: refresh the selected card's stats and screen record */
    ACTION_SHOW_CARD = 2, /* parameter: its location */
    ACTION_REFRESH_CARD_STATS =
        3, /* ActionRefreshCardStats: the same with screen effect 1 (action 1 plays effect 2) */
    ACTION_SHOW_MESSAGE = 4, /* parameters: the address of the text, low halfword first */
    ACTION_SHOW_FULL_TEXT = 5,
    ACTION_SHOW_SELECT_SCREEN = 6,
    ACTION_POINT_TO_ZONE = 7,     /* point at the monster zone just blocked */
    ACTION_FIX_CURSOR_INFO = 8,   /* parameters: the card shown at the bottom of the field, on */
    ACTION_TOSS_COIN = 9,         /* parameters: the side it falls on, the side that was called */
    ACTION_TOSS_THREE_COINS = 10, /* parameter: how many show heads */
    ACTION_ROLL_DIE = 11,         /* parameter: the number it shows */
    ACTION_BEGIN_TURN = 12,
    ACTION_FINISH_TURN = 13,
    ACTION_SHOW_TURN_PASS = 14,
    ACTION_END_DUEL = 15,
    ACTION_SHOW_MATCH_RESULT = 16,
    ACTION_SHOW_EXODIA = 17,
    ACTION_SHOW_DESTINY_BOARD = 18, /* parameter: the number of letters */
    ACTION_SHOW_FINAL_COUNTDOWN = 19,
    ACTION_SHOW_TIME_UP = 20,
    ACTION_ENTER_DRAW_PHASE = 21, /* these six: enum Phase + 21 */
    ACTION_ENTER_STANDBY_PHASE = 22,
    ACTION_ENTER_MAIN_PHASE_1 = 23,
    ACTION_ENTER_BATTLE_PHASE = 24,
    ACTION_ENTER_MAIN_PHASE_2 = 25,
    ACTION_ENTER_END_PHASE = 26,
    ACTION_SET_LIFE_POINTS =
        27, /* parameters: player 0's, then the high halfword of player 0's, player 1's */
    ACTION_FADE_IN = 28,
    ACTION_FADE_OUT = 29,
    ACTION_START_DUEL = 30,
    ACTION_SHOW_DUEL_NUMBER = 31, /* parameter: the duels of the match played before */
    ACTION_REFRESH_ALL_CARD_STATS = 32,
    ACTION_PLACE_TOKEN = 33,        /* parameters: HALFWORD(slot of the Token, enum Token), its CARD_PLACE */
    ACTION_BLOCK_MONSTER_ZONE = 35, /* parameters: the zone (player in bit 7), 1 to block or 0 to free it */
    ACTION_CHANGE_FIELD = 34,       /* parameter: the Field Spell's location */
    ACTION_SHUFFLE_DECK = 36,
    ACTION_DRAW = 37,
    ACTION_SHOW_CHAIN = 38,
    ACTION_SHOW_JUST_A_MOMENT = 39,
    ACTION_SHOW_SURRENDER = 40,
    ACTION_GAIN_LP = 41,
    ACTION_DAMAGE = 42,
    ACTION_PAY_LP = 43, /* at most the Life Points the player has */
    ACTION_SKIP_TURN = 44,
    ACTION_SKIP_DRAW = 45,
    ACTION_SKIP_STANDBY = 46,
    ACTION_SKIP_BATTLE = 47,
    ACTION_SET_DROP_OFF_ACTIVE = 48, /* sets drop_off_active on the player */
    ACTION_END_BATTLE_PHASE = 49,
    ACTION_FORBID_POSITION_CHANGES = 50,
    ACTION_LIMIT_SUMMONS = 51,      /* parameters: the bits to set and to clear in Duelist.summon_limits */
    ACTION_LIMIT_NEXT_SUMMONS = 52, /* the same for the player's next turn */
    ACTION_LIST_LOCATION = 53,      /* adds the location to Duelist.listed_locations, or removes it */
    ACTION_CARD_EFFECT = 54, /* apply a card's lasting effect: the card is the parameter (ActionCardEffect) */
    ACTION_HIGHLIGHT_ZONE =
        55,                /* the zone of the card that is the parameter; 1 as the second for one more bit */
    ACTION_MOVE_CARD = 56, /* parameters: the card, its CARD_PLACE (ActionShowCardMove) */
    ACTION_CHANGE_POSITION = 57,
    ACTION_FLIP_CARD = 58,     /* parameter: the card (ActionFlipCard) */
    ACTION_SET_CARD_FLAG = 59, /* parameters: the card, enum CardFlag */
    ACTION_CLEAR_CARD_FLAG = 60,
    ACTION_SET_EFFECT_VALUE = 61,       /* DuelCard.effect_value */
    ACTION_SET_EFFECT_VALUE_BYTES = 62, /* the same from its low and its high byte */
    ACTION_SET_TURN_COUNTER = 63,       /* DuelCard.turn_counter */
    ACTION_INCREMENT_TURN_COUNTER =
        64, /* ActionIncrementTurnCounter: DuelCard.turn_counter++ for the selected card */
    ACTION_DECREMENT_TURN_COUNTER =
        65, /* ActionDecrementTurnCounter: DuelCard.turn_counter-- for the selected card */
    ACTION_RESET_TURN_COUNTER = 66,
    ACTION_SET_SPELL_COUNTERS = 67,
    ACTION_ADD_SPELL_COUNTER = 68, /* up to the card's own limit */
    ACTION_REMOVE_SPELL_COUNTERS = 69,
    ACTION_CLEAR_SPELL_COUNTERS = 70,
    ACTION_SET_SUMMON_FLAGS = 71, /* parameters: the card, enum SummonFlags */
    /* links between cards (DuelCard.link_target, linked_by); parameters: card, linked card, kind */
    ACTION_LINK_EQUIP = 72,      /* kind 1 */
    ACTION_LINK_EQUIP_CARD = 73, /* links a card with kind 2, or undoes it */
    ACTION_LINK_CARD = 74,
    ACTION_LINK_CARD_OR_ZONE = 75, /* the "linked card" of Ground Collapse and Ojama King is a blocked zone */
    ACTION_UNLINK_CARD = 76,
    ACTION_UNLINK_CARD_WITH_TEMPORARY_LINKS =
        77, /* removes reciprocal links after a temporary stat boost ends */
    ACTION_CLEAR_LINKED_BY = 78,
    ACTION_SET_CARD_NEGATED = 79, /* parameters: the card, 1 to set CARD_FLAG_NEGATED or 0 to clear it */
    ACTION_NEGATE = 80,
    ACTION_SET_LIFETIME = 81,          /* DuelCard.lifetime */
    ACTION_END_LINKS_OF_KIND = 83,     /* parameters: the card linked to, the kind of link */
    ACTION_SET_ATTACK_LOCK_TURNS = 82, /* sets how many turns a monster cannot attack */
    ACTION_SHOW_HAND_CARD = 84,
    ACTION_SHOW_SUMMONED_MONSTER = 85, /* card cut-in for a monster summoned or flipped face-up */
    ACTION_SHOW_SUMMON_FROM_HAND = 86,
    ACTION_HIGHLIGHT_CARD = 87,
    ACTION_SHOW_CARD_TO_GRAVEYARD = 88,
    ACTION_SHOW_CARD_CUT_IN = 89, /* card cut-in without a sound effect */
    ACTION_SHOW_DECK_TOP_CARD = 90,
    ACTION_SET_CARD_EFFECT_FLAGS = 91,
    ACTION_OPEN_BATTLE_DISPLAY = 92,
    ACTION_RUN_BATTLE_DISPLAY = 93,
    ACTION_ALLOW_ATTACKS = 94, /* of every monster, as the Battle Phase starts */
    ACTION_FORBID_ATTACKS = 95,
    ACTION_ATTACK_MONSTER = 96, /* parameters: the attacker, the attacked monster */
    ACTION_ATTACK_DIRECTLY = 97,
    ACTION_FORBID_ATTACK = 98, /* parameter: the monster */
    ACTION_ALLOW_ATTACK = 99,
    ACTION_END_BATTLE = 100,
    ACTION_ZERO_ATTACKER_ATK = 101, /* Fairy Box: the attacker's ATK becomes 0 for this battle */
    ACTION_NEGATE_ATTACK = 102,     /* parameter: the attacker; the battle goes to its last step */
    /* parameters: who speaks and, in the high byte, with which picture; the address of the text */
    ACTION_SHOW_CUT_IN = 256,
    ACTION_DUELIST_SPEAKS = 257,
};
typedef enum Action Action16 __attribute__((mode(HI)));

/* the action queue takes halfwords */
void QueueActionParam(Action16 action, u16 param);

/* count predicates: macros, not static inline, because old_agbcc does not fold an inline
   function's 0/1 return into the caller's branch (it materializes the predicate, adding
   instructions and shifting the whole ROM) */
#define NoEmptyFieldSlots(player)  (CountEmptyFieldSlots(player) == 0)
#define HasEmptyFieldSlots(player) (CountEmptyFieldSlots(player) != 0)
#define HasMonsters(player)        (CountMonsters(player) != 0)
#define NoCardsInZones(card, exclude, players, zones, states, a5) \
    (CountCardInZones(card, exclude, players, zones, states, a5) == 0)
#define HasCardsInZones(card, exclude, players, zones, states, a5) \
    (CountCardInZones(card, exclude, players, zones, states, a5) != 0)

/* the face-up copies of a card in the zones of the players; with first_only the search ends at the first
   (as an inline function, old_agbcc loads the card last) */
#define CountFaceUpInZones(card, players, zones, first_only)                                            \
    CountCardInZones(card, LOCATION_NONE, players, zones, STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, \
                     first_only)
/* CountFaceUpMonsters for both players' fields */
#define CountFaceUpMonstersOnField(card) CountFaceUpInZones(card, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER, 0)

/* ends a handler step by asking for a card in the hand, and is also the step that waits for it */
#define ASK_FOR_HAND_CARD(text, wait_step)                      \
    AskQuestion(text);                                          \
    return wait_step;                                           \
    case wait_step:                                             \
        if (PickFieldLocation(PICK_HAND)) PlaySfx(SOUND_ERROR); \
        return wait_step

/* no effect goes on, and the next phase step is the end of the duel */
#define END_DUEL()                                   \
    EffectContext.pending_count = 0;                 \
    EffectContext.chain.initial_length = 0;          \
    EffectContext.chain.length = 0;                  \
    EffectContext.resolve_step = RESOLVE_NONE;       \
    EffectContext.respond_step = RESPONSE_NONE;      \
    DuelProgress.phase_step = DUEL_STEP_FINISH_DUEL; \
    DUEL_FIELD->select.phase_state = 0;              \
    DUEL_FIELD->select.phase_frames = 0

/* where and how a card is put on the field: what ActionMoveCard and action 33 (a Token) take */
#define CARD_PLACE(player, zone, index, face_up, defense) \
    (((player) & 1) << 15 | (zone) << 10 | ((index) & 63) << 4 | ((face_up) & 1) << 3 | ((defense) & 1) << 2)
/* and its parts */
#define PLACED_PLAYER(place)  (((place) & 1 << 15) >> 15)
#define PLACED_ZONE(place)    (((place) & 31 << 10) >> 10)
#define PLACED_INDEX(place)   (((place) & 63 << 4) >> 4)
#define PLACED_FACE_UP(place) (((place) & 1 << 3) >> 3)
#define PLACED_DEFENSE(place) (((place) & 1 << 2) >> 2)

/* how a monster was summoned: each sets a card flag (ActionSetSummonFlags) */
enum SummonFlags
{
    SUMMON_PROPER = MASK_BIT(0),
    SUMMON_NORMAL = MASK_BIT(1),
    SUMMON_SPECIAL = MASK_BIT(2),
    SUMMON_BY_MONSTER_REBORN = MASK_BIT(3),
    SUMMON_FROM_GRAVEYARD = MASK_BIT(4),
    /* only for RecordSpecialSummon: a monster that cannot be summoned face-down is not turned face-up */
    SUMMON_KEEP_FACE_DOWN = MASK_BIT(5),
};
typedef enum SummonFlags SummonFlags16 __attribute__((mode(HI)));

/* Duelist.summon_limits: what the player may not do */
enum SummonLimits
{
    SUMMON_LIMIT_NORMAL = MASK_BIT(0),
    SUMMON_LIMIT_FLIP = MASK_BIT(1),
    SUMMON_LIMIT_SPECIAL = MASK_BIT(2),
};
typedef enum SummonLimits SummonLimits16 __attribute__((mode(HI)));

/* a number that an effect keeps in two of its target bytes */
#define TARGETS_AS_NUMBER(args, n) HALFWORD((args)->targets[n], (args)->targets[(n) + 1])

/* what a monster is Tributed for (CanTributeCard) */
enum TributeFor
{
    TRIBUTE_FOR_NORMAL_SUMMON = 1,
    TRIBUTE_FOR_SPECIAL_SUMMON = 2,
    TRIBUTE_FOR_EFFECT = 3,
};

/* how a monster in the hand may be Normal Summoned (GetNormalSummonWays) */
enum NormalSummonWays
{
    NORMAL_SUMMON_ALLOWED = 1, /* by the card itself */
    NORMAL_SUMMON_NOW = 2,
    NORMAL_SUMMON_WITH_TRIBUTE = 4,
};

#endif
