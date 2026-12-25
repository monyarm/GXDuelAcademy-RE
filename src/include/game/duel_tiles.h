#ifndef GAME_DUEL_TILES_H
#define GAME_DUEL_TILES_H

/* where the duel screen's sprites have their tiles (numbers for OBJ_TILE and OBJ_TILE_ADDRESS) */
enum DuelObjTile
{
    DUEL_TILE_KIND_ICON = 0x0C, /* a monster's type, a Spell's or Trap's subtype */
    DUEL_TILE_SMALL_DIGITS = 0x12,
    DUEL_TILE_COUNTERS = 0x1C,
    DUEL_TILE_BATTLE_LP_DIGITS = 0x20, /* in the battle picture */
    DUEL_TILE_ATTRIBUTE_ICON = 0x4C,
    DUEL_TILE_COUNTER_BOXES = 0xB8,
    DUEL_TILE_CARD_NAME = 0x140, /* the bar at the bottom: name, or values of a monster */
    DUEL_TILE_LP_DIGITS = 0x1C0,
    DUEL_TILE_COMMAND_ICONS = 0x1C0,
    DUEL_TILE_WIN_LETTERS = 0x200, /* also the banner of a duel with a task */
    DUEL_TILE_NEGATED_MARK = 0x21E,
    DUEL_TILE_BURST_RING = 0x220,
};

/* the sheet ui_duel_lp_digits: 0 to 9 of 2 x 2 tiles each, then the sign */
#define LP_DIGIT(digit) ((digit) * 2)
#define LP_SIGN         22

#endif
