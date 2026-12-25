#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "game/hand.h"

/* the card under the cursor stands out */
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
    if (count > 10) count = 10;
    if (player == 0) {
        x = 77;
        if (count > 5) step = 95 / (count - 1);
        else step = 24;
    } else {
        x = 172;
        y = 508;
        if (count > 5) step = 95 / (count - 1);
        else step = 24;
    }

    for (i = 0; i < count; i++) {
        u8 frame = HAND_CARD_FRAME(player, i);

        if (player == 0) {
            y = i == DuelFieldState.cursor_hand_card && DuelFieldState.cursor_row == 0 ? 122 : 126;
            AddOamEntry(POSITION(x, y - 4), OBJ_16x32, HAND_CARD_TILE(58, frame));
            x += step;
        } else {
            if (!revealed)
                AddFlippedOamEntry(POSITION(x, y - 12), OBJ_16x32, HAND_CARD_TILE(56, frame),
                                   OBJ_ATTR1_VFLIP);
            else
                AddFlippedOamEntry(POSITION(x, y - 12), OBJ_16x32, HAND_CARD_TILE(58, frame),
                                   OBJ_ATTR1_VFLIP);
            x -= step;
        }
    }
    if (Duelist[player].hand_count > (u32)HAND_CARDS_SHOWN && cursor_zone == ZONE_HAND &&
        cursor_player == player) {
        DRAW_HAND_ARROWS(x, player ? 78 : 72, player ? 185 : 180, player ? 0 : 128)
    }
}
