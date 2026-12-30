#ifndef GAME_CARD_LIST_TILES_H
#define GAME_CARD_LIST_TILES_H

/* where the card lists' sprites have their tiles (LoadCardListSprites; numbers for OBJ_TILE and OBJ_TILE_ADDRESS) */
enum CardListObjTile
{
    /* the sheet ui_deck_info_frame: a box's edges, the tips of a speech bubble and of the scroll bar's card name */
    LIST_TILE_BOX_LEFT = 0x20,
    LIST_TILE_BOX_MIDDLE = 0x21,
    LIST_TILE_BOX_RIGHT = 0x2B,
    LIST_TILE_LOWER_BOX = 0x2C, /* a small box below the first entry */
    LIST_TILE_BUBBLE_TIP_DOWN = 0x31,
    LIST_TILE_BUBBLE_TIP_UP = 0x32,
    LIST_TILE_CARD_NAME_TIP = 0x51,
    LIST_TILE_BOX_PICTURES = 0xA0, /* what is in the open box */
    LIST_TILE_LOWER_BOX_PICTURE = 0xBD,
    LIST_TILE_CARD_NAME = 0xA0, /* the card at the scroll bar's place, in two rows */
    LIST_TILE_CARD_TEXT = 0x160,
    LIST_TILE_ARROW_UP = 0x298,
    LIST_TILE_ARROW_DOWN = 0x2B8,
    LIST_TILE_SCROLL_BAR = 0x2AC, /* its upper end, lower end, middle, and 7 to 1 lines of the middle */
    LIST_TILE_DECK_COUNT_DIGITS = 0x2CC,
    LIST_TILE_SORT_ICON = 0x2D6,
    LIST_TILE_CARD_NAME_BAR = 0x2D8,
    LIST_TILE_SPELL_COUNTER = 0x2DD,
    LIST_TILE_CARD_PICTURE = 0x310, /* the first of its two places, the other 4 rows below */
    LIST_TILE_CARD_FRAMES = 0x318,
    LIST_TILE_CURSOR_BAR = 0x360, /* its left end, then the middle */
    LIST_TILE_CURSOR_BAR_RIGHT = 0x364,
    LIST_TILE_BOX_CURSOR = 0x3A0, /* three sizes */
};

/* BG tiles: the line of text of the chosen card (DrawEntryName), two rows of 64 */
#define CHOSEN_NAME_TILE  194
#define CHOSEN_NAME_WIDTH 64
#define CHOSEN_NAME_LOWER (CHOSEN_NAME_TILE + CHOSEN_NAME_WIDTH)

#endif
