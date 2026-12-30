#ifndef GAME_DUEL_TILES_H
#define GAME_DUEL_TILES_H

/* where the duel screen's sprites have their tiles (numbers for OBJ_TILE and OBJ_TILE_ADDRESS) */
enum DuelObjTile
{
    DUEL_TILE_KIND_ICON = 0x0C, /* a monster's type, a Spell's or Trap's subtype */
    DUEL_TILE_SMALL_DIGITS = 0x12,
    DUEL_TILE_PHASE_BOARD =
        0x1C, /* 32 pixels wide: the turn, then a phase in each row, last the button for the time */
    DUEL_TILE_TURN_POINTER = 0x32,
    DUEL_TILE_BATTLE_LP_DIGITS = 0x20, /* in the battle picture */
    DUEL_TILE_ATTRIBUTE_ICON = 0x4C,
    DUEL_TILE_PHASE_LIT = 0x5E,     /* the phases once more, lit */
    DUEL_TILE_COUNTER_BOXES = 0xB8, /* for Spell Counters, then for turns */
    DUEL_TILE_TURN_COUNTER_BOX = 0xF8,
    DUEL_TILE_ATTACKER_MARK = 0x8C,
    DUEL_TILE_LINK_MARK = 0xC0,
    DUEL_TILE_PLACE_ARROW = 0xC8, /* the opponent's in layout 0, the player's below it */
    DUEL_TILE_TIME = 0x10C,       /* its left and its right half */
    DUEL_TILE_TIME_RIGHT = 0x110,
    DUEL_TILE_HAND_COUNT = 0x114,
    DUEL_TILE_TIME_BUTTON = 0x11C,
    DUEL_TILE_SCROLL_ARROW = 0x138, /* then the same while its key is pressed */
    DUEL_TILE_BUBBLE_ARC = 0x13A,
    DUEL_TILE_BUBBLE_TAIL = 0x13B, /* of the counters of a card */
    DUEL_TILE_CARD_NAME = 0x140,   /* the bar at the bottom: name, or values of a monster */
    DUEL_TILE_LP_DIGITS = 0x1C0,
    DUEL_TILE_COMMAND_ICONS = 0x1C0,
    DUEL_TILE_BANNER = 0x200, /* the texts that cross the screen, and what is shown in their place */
    DUEL_TILE_NEGATED_MARK = 0x21E,
    DUEL_TILE_BURST_RING = 0x220,
};

/* the palettes of a banner, which goes through their colors */
#define BANNER_PALETTE 10
#define BANNER_COLORS  6
#define BANNER_COLOR() ((u16)(SysState.frame_count % 23u) / 4 % (u32)BANNER_COLORS)

/* the sheet ui_duel_lp_digits: 0 to 9 of 2 x 2 tiles each, then the sign */
#define LP_DIGIT(digit) ((digit) * 2)
#define LP_SIGN         22

#endif
