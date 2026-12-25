#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "game/hand.h"

/* the card under the cursor stands out */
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
    if (count > 10) count = 10;
    if (player == 0) {
        x = 56;
        if (count > 5) step = 104 / (count - 1);
        else step = 27;
    } else {
        x = 144;
        y = 0;
        if (count > 5) step = 64 / (count - 1);
        else step = 16;
    }

    for (i = 0; i < count; i++) {
        u8 frame = HAND_CARD_FRAME(player, i);

        if (player == 0) {
            y = i == DuelFieldState.cursor_hand_card && DuelFieldState.cursor_row == 0 ? 113 : 122;
            AddOamEntry(POSITION(x, y), OBJ_16x32, HAND_CARD_TILE(57, frame));
            AddOamEntry(POSITION(x + 16, y), OBJ_8x32, HAND_CARD_TILE(59, frame));
            x += step;
        } else {
            if (!revealed) AddOamEntry(POSITION(x, y), OBJ_16x16, HAND_CARD_TILE(52, frame));
            else AddOamEntry(POSITION(x, y), OBJ_16x16, HAND_CARD_TILE(116, frame));
            x -= step;
        }
    }
    if (Duelist[player].hand_count > (u32)HAND_CARDS_SHOWN && cursor_zone == ZONE_HAND &&
        cursor_player == player) {
        DRAW_HAND_ARROWS(x, player ? 76 : 56, player ? 156 : 172, player ? 4 : 128)
    }
}
