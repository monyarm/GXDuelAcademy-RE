#include "global.h"
#include "game/debug.h"
#include "strings/debug_strings.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"
#include "video.h"

u32 GetDialogueMap(void);

/* an assertion that only reports: Cx, Cy, Cw and Ch are the original's names; JP has one line less above */
#define CHECK(line, text, condition) \
    if (!(condition)) AgbAssert(str_msg_main_c, (line) - REGION_JP, str_msg_main_c_##text, 0)

/* tiles of the window, from Dialogue.window_tile on */
enum WindowTile
{
    WINDOW_NOTHING = 0,
    WINDOW_INSIDE = 1,
    WINDOW_TOP_LEFT = 2,
    WINDOW_TOP = 3,
    WINDOW_TOP_RIGHT = 4,
    WINDOW_LEFT = 5,
    WINDOW_RIGHT = 6,
    WINDOW_BOTTOM_LEFT = 7,
    WINDOW_BOTTOM = 8,
    WINDOW_BOTTOM_RIGHT = 9,
};

#define PUT(tile)  *cell++ = (dialogue->window_tile + (tile)) | palette
#define NEXT_ROW() cell += BG_MAP_WIDTH - Cw
#define PUT_ROW(left, middle, right)          \
    PUT(left);                                \
    for (x = 1; x < Cw - 1; x++) PUT(middle); \
    PUT(right)

/* a part of the dialogue's window: rect is a DIALOGUE_RECT, part an enum DialogueBoxPart (bit 31: nothing sets it) */
void DrawDialogueBoxRect(u32 rect, u32 part, u16 filled) {
    struct Dialogue *dialogue = SysState.dialogue;
    u32 what = LOW_HALF(part);
    u32 from_top = part >> 31;
    u32 Cx = LOW_BYTE(rect);
    u32 Cy = HIGH_BYTE(LOW_HALF(rect));
    u32 Cw = LOW_BYTE((u16)HIGH_HALF(rect));
    u32 Ch = HIGH_BYTE((u16)HIGH_HALF(rect));
    u32 x, y;
    u16 *cell;
    u16 palette;

    if (dialogue == NULL) return;
    palette = MAP_TILE(0, DIALOGUE_PALETTE(dialogue) & 15);
    if (what == DIALOGUE_BOX_NOTHING && !from_top) CHECK(218, 1, Cy > 0);
    CHECK(223, 2, Cx < 29);
    CHECK(224, 3, Cy < 19);
    CHECK(225, 4, Cx + Cw <= 30);
    if (what == DIALOGUE_BOX_NOTHING && from_top == 1) {
        CHECK(227, 5, Cy + Ch <= 19);
    } else {
        CHECK(230, 6, Cy + Ch <= 20);
    }
    cell = (u16 *)(GetDialogueMap() + Cy * (BG_MAP_WIDTH * 2)) + Cx;
    switch (what) {
        case DIALOGUE_BOX_CLEAR:
        default:
            for (y = 0; y < Ch; y++) {
                for (x = 0; x < Cw; x++) PUT(WINDOW_NOTHING);
                NEXT_ROW();
            }
            break;
        case DIALOGUE_BOX_NOTHING:
            break;
        case DIALOGUE_BOX_FRAME:
            PUT_ROW(WINDOW_TOP_LEFT, WINDOW_TOP, WINDOW_TOP_RIGHT);
            NEXT_ROW();
            for (y = 1; y < Ch - 1; y++) {
                PUT(WINDOW_LEFT);
                if (filled) {
                    for (x = 1; x < Cw - 1; x++) PUT(WINDOW_INSIDE);
                } else cell += Cw - 2;
                PUT(WINDOW_RIGHT);
                NEXT_ROW();
            }
            PUT_ROW(WINDOW_BOTTOM_LEFT, WINDOW_BOTTOM, WINDOW_BOTTOM_RIGHT);
            break;
    }
}
