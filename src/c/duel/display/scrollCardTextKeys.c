#include "global.h"
#include "game/card_text.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

void DrawCardText(u16 dimmed);

/* the text of a card over the duel while R is held: up and down scroll it; 1 when R is let go */
s32 ScrollCardTextKeys(void) {
    s32 done;
    u16 keys = SysState.keys_held;

    done = 0;
    if (keys & KEY_R) {
        if (DuelFieldState.text_lines > CARD_TEXT_ROWS - 3) {
            if (SysState.keys_pressed & KEY_UP && DuelFieldState.text_top != 0) {
                u8 row;

                DuelFieldState.text_scroll += 8;
                DuelFieldState.text_top--;
                row = DuelFieldState.text_row + CARD_TEXT_ROWS - 1;
                if (row >= CARD_TEXT_ROWS) row -= CARD_TEXT_ROWS;
                DRAW_CARD_TEXT_LINE(row, DuelFieldState.text_top - 1);
                if ((s8)--DuelFieldState.text_row < 0) DuelFieldState.text_row = CARD_TEXT_ROWS - 1;
                DuelFieldState.text_scroll = 0;
            }
            if (SysState.keys_pressed & KEY_DOWN &&
                DuelFieldState.text_top + CARD_TEXT_ROWS - 1 < DuelFieldState.text_lines) {
                DuelFieldState.text_scroll -= 8;
                DuelFieldState.text_top++;
                DRAW_CARD_TEXT_LINE(DuelFieldState.text_row, DuelFieldState.text_top + CARD_TEXT_ROWS - 2);
                if (++DuelFieldState.text_row == CARD_TEXT_ROWS) DuelFieldState.text_row = 0;
                DuelFieldState.text_scroll = 0;
            }
        }
    } else {
        done = 1;
    }
    DrawCardText(0);
    return done;
}
