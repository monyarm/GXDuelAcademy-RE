#ifndef GAME_DUEL_H
#define GAME_DUEL_H

/* the other duelist (players are 0 and 1) */
#define OPPONENT(player) (1 - (player))

/* no card location (a location is player << 7 | index into Duelist.cards) */
#define LOCATION_NONE 255

/* players as a bit mask (bit = player): FindCardInZones and friends */
#define PLAYER_MASK(player) (1 << (player))
#define PLAYER_MASK_BOTH    3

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
};

/* zones as a bit mask (bit = the zone's first slot): FindCardInZones */
enum ZoneMask
{
    ZONE_MASK_MONSTER = 1 << ZONE_MONSTER,
    ZONE_MASK_SPELL_TRAP = 1 << ZONE_SPELL_TRAP,
    ZONE_MASK_FIELD = 1 << ZONE_FIELD,
};

/* a card's state as a bit mask (CardMatchesFilter's filter: a card passes when the bits of its face and
   battle position are set) */
enum CardStateMask
{
    STATE_FACE_DOWN = 1 << 0,
    STATE_FACE_UP = 1 << 1,
    STATE_ATTACK = 1 << 2,
    STATE_DEFENSE = 1 << 3,
    STATE_UNK_8 = 1 << 8, /* also tests card flags 31 (must be clear) and 32 (must be set) */
};

#endif
