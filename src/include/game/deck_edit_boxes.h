#ifndef GAME_DECK_EDIT_BOXES_H
#define GAME_DECK_EDIT_BOXES_H

#include "game/obj_frame.h"

/* the box around the chosen column of a card list: three frames while it is chosen from, then the still one;
   the first column has a narrower one */
#define COLUMN_BOX_STILL 3
#define COLUMN_BOX_FIRST 4

extern const struct ObjFrame deck_edit_boxes[];
extern const u16 deck_edit_card_columns[];

#endif
