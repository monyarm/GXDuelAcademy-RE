#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "game/hand.h"

void DrawHandLayout1(u8 player) {
    s32 y;
    u16 place = GetCursorPlace();
    u8 cursor_zone = PLACE_ZONE(place);
    u32 cursor_player = PLACE_PLAYER(place);
    s32 count = Duelist[player].hand_count;
    s32 i;
    u16 revealed = IsHandRevealed(1);
    u16 x;
    u8 step;

    ClampFirstHandCard(player);
    if (count > HAND_CARDS_SHOWN) count = HAND_CARDS_SHOWN;
    if (player == 0) {
        x = HAND_X_1;
        SET_HAND_CARD_STEP(HAND_WIDTH_1, HAND_APART_1);
    } else {
        x = OPPONENT_HAND_X_1;
        y = 512 + OPPONENT_HAND_Y_1 + 12;
        SET_HAND_CARD_STEP(OPPONENT_HAND_WIDTH_1, OPPONENT_HAND_APART_1);
    }

    for (i = 0; i < count; i++) {
        u8 frame = HAND_CARD_FRAME(player, i);

        if (player == 0) {
            y = IS_CURSOR_ON_HAND_CARD(i) ? HAND_Y_1 - 4 : HAND_Y_1;
            AddOamEntry(POSITION(x, y - 4), OBJ_16x32, HAND_CARD_TILE(HAND_CARD_TILES_1, frame));
            x += step;
        } else {
            if (!revealed)
                AddFlippedOamEntry(POSITION(x, y - 12), OBJ_16x32, HAND_CARD_TILE(HAND_BACK_TILES_1, frame),
                                   OBJ_ATTR1_VFLIP);
            else
                AddFlippedOamEntry(POSITION(x, y - 12), OBJ_16x32, HAND_CARD_TILE(HAND_CARD_TILES_1, frame),
                                   OBJ_ATTR1_VFLIP);
            x -= step;
        }
    }
    if (HAND_SCROLLS(player)) {
        DRAW_HAND_ARROWS(x, player ? 78 : 72, player ? 185 : 180, player ? 0 : 128)
    }
}
