#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldView.h"
#include "game/field_view.h"
#include "game/hand.h"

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
    if (count > HAND_CARDS_SHOWN) count = HAND_CARDS_SHOWN;
    if (player == 0) {
        x = HAND_X_2;
        SET_HAND_CARD_STEP(HAND_WIDTH_2, HAND_APART_2);
    } else {
        x = OPPONENT_HAND_X_2 + 8;
        SET_HAND_CARD_STEP(OPPONENT_HAND_WIDTH_2, OPPONENT_HAND_APART_2);
    }

    for (i = 0; i < count; i++) {
        u8 frame = HAND_CARD_FRAME(player, i);

        if (player == 0) {
            u16 y = IS_CURSOR_ON_HAND_CARD(i) ? HAND_Y_2 - 7 : HAND_Y_2;

            if (FieldView.scroll > 48) y += FieldView.frames * speed;
            AddOamEntry(POSITION(x - 4, y), OBJ_32x32, HAND_CARD_TILE(HAND_CARD_TILES_2, frame));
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
                y = y * speed + 512 + OPPONENT_HAND_Y_2;
            } else y = 512 + OPPONENT_HAND_Y_2;
            if (!revealed)
                AddFlippedOamEntry(POSITION(x - 4, y), OBJ_32x32, HAND_CARD_TILE(HAND_BACK_TILES_2, frame),
                                   OBJ_ATTR1_VFLIP);
            else
                AddFlippedOamEntry(POSITION(x - 4, y), OBJ_32x32, HAND_CARD_TILE(HAND_CARD_TILES_2, frame),
                                   OBJ_ATTR1_VFLIP);
            x -= step;
        }
    }
    if (HAND_SCROLLS(player) && !FieldView.moving) {
        DRAW_HAND_ARROWS(x, player ? 54 : 56, player ? 196 : 198, player ? 0 : 128)
    }
}
