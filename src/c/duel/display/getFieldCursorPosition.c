#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldPosition.h"

/* where the cursor is drawn at one of its places (PlaceToCursor), as SCREEN_POSITION */
u32 GetFieldCursorPosition(u16 place) {
    u32 column = (u8)place;
    u32 row = HIGH_BYTE(place);
    u16 x = field_positions_2[row - 1][column].x;
    u16 y = field_positions_2[row - 1][column].y;
    u32 count;

    switch (row) {
        case 0:
            count = Duelist[0].hand_count;
            if (count > 10) count = 10;
            if (count <= 5) x = DuelFieldState.cursor_hand_card * 24 + 77;
            else x = 95 / (s32)(count - 1) * DuelFieldState.cursor_hand_card + 77;
            y = 122;
            break;
        case 5:
            count = Duelist[1].hand_count;
            if (count > 10) count = 10;
            if (count <= 5) x = 172 - DuelFieldState.cursor_hand_card * 24;
            else x = 172 - 95 / (s32)(count - 1) * DuelFieldState.cursor_hand_card;
            y = 0;
            break;
    }
    if ((u16)(row - 1) <= 3) x -= 4;
    if (row == 5) x += 4;
    return POSITION(x, y);
}
