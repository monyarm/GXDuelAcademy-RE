#ifndef GAME_HAND_H
#define GAME_HAND_H

/* the hands on the duel field (DrawHandLayout0..2) */

#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"

u16 GetCursorPlace(void);
u32 GetCardAtPlace(u32 place);
s32 GetCardFrame(s32 location);
u16 IsHandRevealed(s32 player);
void ClampFirstHandCard(s32 player);
void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip);

/* a hand card in the colors of its frame */
#define HAND_CARD_TILE(tile, frame) OBJ_TILE(tile, 2, FRAME_OBJ_PALETTE(frame))

/* of card i of those shown */
#define HAND_CARD_FRAME(player, i)                                            \
    GetCardFrame(GetCardAtPlace((u16)((u8)(((player) & 1) << 7 | ZONE_HAND) | \
                                      (u8)(DuelFieldState.first_hand_card[player] + (i)) << 8)))

/* the arrows beside a hand of more than 10 cards; one blinks while its key is pressed. `shift` is a u16 variable for
   their movement: the original reuses the cards' x, which its register allocation shows */
#define DRAW_HAND_ARROWS(shift, left_x, right_x, y)                                     \
    {                                                                                   \
        u32 left = (SysState.keys_pressed & KEY_LEFT) != 0;                             \
        u32 right = (SysState.keys_pressed & KEY_RIGHT) != 0;                           \
        s32 x1 = left_x;                                                                \
        s32 x2 = right_x;                                                               \
        s32 row;                                                                        \
                                                                                        \
        if (left) left = SysState.frame_count >> 2 & 1;                                 \
        if (right) right = SysState.frame_count >> 2 & 1;                               \
        shift = SysState.frame_count >> 2 & 3;                                          \
        row = y;                                                                        \
        AddOamEntry(POSITION(x1 - shift, row), OBJ_FLIP_X, OBJ_TILE(left + 312, 1, 0)); \
        AddOamEntry(POSITION(x2 + shift, row), OBJ_8x8, OBJ_TILE(right + 312, 1, 0));   \
    }

#endif
