#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

void BlitTilesToVram(void *tiles, u16 first, u8 height);
void DrawCardText(u16 dimmed);

/* the text of a card over the duel while R is held: up and down scroll it; 1 when R is let go */
s32 ScrollCardTextKeys(void) {
    s32 done;
    u16 keys = SysState.keys_held;

    done = 0;
    if (keys & KEY_R) {
        if (DuelFieldState.text_lines > 11) {
            if (SysState.keys_pressed & KEY_UP && DuelFieldState.text_top != 0) {
                u8 row;

                DuelFieldState.text_scroll += 8;
                DuelFieldState.text_top--;
                row = DuelFieldState.text_row + 13;
                if (row > 13) row -= 14;
                BlitTilesToVram((u8 *)&OBJ_VRAM + 0x6400 + row * 512, (DuelFieldState.text_top - 1) * 16, 1);
                if ((s8)--DuelFieldState.text_row < 0) DuelFieldState.text_row = 13;
                DuelFieldState.text_scroll = 0;
            }
            if (SysState.keys_pressed & KEY_DOWN &&
                DuelFieldState.text_top + 13 < DuelFieldState.text_lines) {
                DuelFieldState.text_scroll -= 8;
                DuelFieldState.text_top++;
                BlitTilesToVram((u8 *)&OBJ_VRAM + 0x6400 + DuelFieldState.text_row * 512,
                                (DuelFieldState.text_top + 12) * 16, 1);
                if (++DuelFieldState.text_row == 14) DuelFieldState.text_row = 0;
                DuelFieldState.text_scroll = 0;
            }
        }
    } else {
        done = 1;
    }
    DrawCardText(0);
    return done;
}
