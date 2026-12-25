#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldView.h"
#include "game/field_view.h"
#include "game/hand.h"

/* the card under the cursor stands out */
void DrawHandLayout2(u8 player) {
    s32 speed = GetScrollSpeed();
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
        if (count > 5) step = 128 / (count - 1);
        else step = 32;
    } else {
        x = 180;
        if (count > 5) step = 128 / (count - 1);
        else step = 32;
    }

    for (i = 0; i < count; i++) {
        u8 frame = HAND_CARD_FRAME(player, i);

        if (player == 0) {
            u16 y = i == DuelFieldState.cursor_hand_card && DuelFieldState.cursor_row == 0 ? 115 : 122;

            if (FieldView.scroll > 48) y += FieldView.frames * speed;
            AddOamEntry(POSITION(x - 4, y), OBJ_32x32, HAND_CARD_TILE(56, frame));
            x += step;
        } else {
            u16 y;

            if (FieldView.scroll > 0 && FieldView.scroll <= 47) {
                y = FieldView.frames - 48 / speed;
                if (FieldView.far) {
                    switch (speed) {
                        case 4:
                            y -= 8;
                            break;
                        case 8:
                            y -= 4;
                            break;
                        case 16:
                            y -= 2;
                            break;
                    }
                }
                y = y * speed + 495;
            } else y = 495;
            if (!revealed)
                AddFlippedOamEntry(POSITION(x - 4, y), OBJ_32x32, HAND_CARD_TILE(52, frame), OBJ_ATTR1_VFLIP);
            else
                AddFlippedOamEntry(POSITION(x - 4, y), OBJ_32x32, HAND_CARD_TILE(56, frame), OBJ_ATTR1_VFLIP);
            x -= step;
        }
    }
    if (Duelist[player].hand_count > (u32)HAND_CARDS_SHOWN && cursor_zone == ZONE_HAND &&
        cursor_player == player && !FieldView.moving) {
        DRAW_HAND_ARROWS(x, player ? 54 : 56, player ? 196 : 198, player ? 0 : 128)
    }
}
