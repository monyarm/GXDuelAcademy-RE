#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "game/hand.h"

void DrawHandLayout0(u8 player) {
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
        x = HAND_X_0;
        SET_HAND_CARD_STEP(HAND_WIDTH_0, HAND_APART_0);
    } else {
        x = OPPONENT_HAND_X_0;
        y = OPPONENT_HAND_Y_0;
        SET_HAND_CARD_STEP(OPPONENT_HAND_WIDTH_0, OPPONENT_HAND_APART_0);
    }

    for (i = 0; i < count; i++) {
        u8 frame = HAND_CARD_FRAME(player, i);

        if (player == 0) {
            y = IS_CURSOR_ON_HAND_CARD(i) ? HAND_Y_0 - 9 : HAND_Y_0;
            AddOamEntry(POSITION(x, y), OBJ_16x32, HAND_CARD_TILE(HAND_CARD_TILES_0, frame));
            AddOamEntry(POSITION(x + 16, y), OBJ_8x32, HAND_CARD_TILE(HAND_CARD_TILES_0 + 2, frame));
            x += step;
        } else {
            if (!revealed) AddOamEntry(POSITION(x, y), OBJ_16x16, HAND_CARD_TILE(HAND_BACK_TILES_0, frame));
            else AddOamEntry(POSITION(x, y), OBJ_16x16, HAND_CARD_TILE(OPPONENT_HAND_CARD_TILES_0, frame));
            x -= step;
        }
    }
    if (HAND_SCROLLS(player)) {
        DRAW_HAND_ARROWS(x, player ? 76 : 56, player ? 156 : 172, player ? 4 : 128)
    }
}
