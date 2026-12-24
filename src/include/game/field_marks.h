#ifndef GAME_FIELD_MARKS_H
#define GAME_FIELD_MARKS_H

/* the marks over cards of the duel field that bob up and down, one pixel every 4 frames */

#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

#define ATTACKER_MARK_TILE 0x8C
#define MARK_HEIGHT        12 /* above the card */
#define MARK_BOUNCE_STEP   (SysState.frame_count >> 2 & 3)
/* the field place of the turn player's monster `index` */
#define ATTACKER_PLACE(index) \
    ((u8)PLAYER_ZONE(DUEL_FIELD->select.turn_player & 1, ZONE_MONSTER) | (u8)(index) << 8)

u32 GetCardAtPlace(u16 place); /* a u8 in game/field.h */
u16 PlaceToCursor(u32 place);
u16 TestCardFlagAt(u32 location, u32 flag);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* loads the turn player's mark from `sheet`, 16 tiles wide, whose marks start in `row` */
#define LOAD_ATTACKER_MARK(sheet, row, height)                                                              \
    if (!(DuelFieldState.flags & FIELD_ATTACKER_MARK_LOADED)) {                                             \
        CopyTilesToObjColumns(OBJ_TILE_ADDRESS(ATTACKER_MARK_TILE),                                         \
                              (sheet) + (DUEL_FIELD->select.turn_player * (height) + (row)) * (16 * 32), 2, \
                              (height), 16);                                                                \
        DuelFieldState.flags |= FIELD_ATTACKER_MARK_LOADED;                                                 \
    }

#endif
