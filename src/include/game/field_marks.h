#ifndef GAME_FIELD_MARKS_H
#define GAME_FIELD_MARKS_H

#include "structs/DuelCard.h"
/* the marks over cards of the duel field that bob up and down, one pixel every 4 frames */

#include "game/duel.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

/* a card list that looks at the field shows them although a screen runs */
#define SHOWS_FIELD_MARKS() (!DuelState.screen_running || DuelState.looking_at_field)
#define SHOWS_FIELD_CURSOR()                                                                     \
    ((DuelFieldState.flags & (FIELD_CURSOR_SHOWN | FIELD_MARKS_HIDDEN)) == FIELD_CURSOR_SHOWN && \
     !DuelState.screen_running)
#define SHOWS_ATTACKER_MARKS()                                                                    \
    ((DUEL_FIELD->select.phase == PHASE_BATTLE && !(DuelFieldState.flags & FIELD_MARKS_HIDDEN) && \
      !DuelState.screen_running) ||                                                               \
     DuelState.looking_at_field)

/* what a layout draws over the field after its cursor (DrawFieldMarksLayout0..2) */
#define DRAW_FIELD_MARKS(layout)                              \
    if (SHOWS_FIELD_MARKS()) DrawCursorCardCounter();         \
    if (SHOWS_ATTACKER_MARKS()) DrawAttackerMarks##layout();  \
    else DuelFieldState.flags &= ~FIELD_ATTACKER_MARK_LOADED; \
    if (SHOWS_FIELD_MARKS()) {                                \
        DrawPlacesToChoose##layout();                         \
        DrawNegatedMark##layout();                            \
        DrawCardLinkMarks##layout();                          \
    }

#define MARK_HEIGHT      12 /* above the card */
#define MARK_BOUNCE_STEP (SysState.frame_count >> 2 & 3)
/* the field place of the turn player's monster `index` */
#define ATTACKER_PLACE(index) \
    ((u8)PLAYER_ZONE(DUEL_FIELD->select.turn_player & 1, ZONE_MONSTER) | (u8)(index) << 8)

u32 GetCardAtPlace(u16 place); /* a u8 in game/field.h */
u16 PlaceToCursor(u32 place);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* loads the turn player's mark from `sheet`, 16 tiles wide, whose marks start in `row` */
#define LOAD_ATTACKER_MARK(sheet, row, height)                                                              \
    if (!(DuelFieldState.flags & FIELD_ATTACKER_MARK_LOADED)) {                                             \
        CopyTilesToObjColumns(OBJ_TILE_ADDRESS(DUEL_TILE_ATTACKER_MARK),                                    \
                              (sheet) + (DUEL_FIELD->select.turn_player * (height) + (row)) * (16 * 32), 2, \
                              (height), 16);                                                                \
        DuelFieldState.flags |= FIELD_ATTACKER_MARK_LOADED;                                                 \
    }

#endif
