#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldPosition.h"
#include "structs/FieldView.h"

#define PLACE_ROW(place)    ((u8)((place) >> 8))
#define PLACE_COLUMN(place) ((u8)(place))

/* GetPlacePoint for layout 2, where the middle view shows rows 2 and 3 elsewhere */
u32 GetPlacePositionLayout2(u16 place) {
    u32 count;
    u16 x = field_positions_9[PLACE_ROW(place) - 1][PLACE_COLUMN(place)].x;
    u16 y = field_positions_9[PLACE_ROW(place) - 1][PLACE_COLUMN(place)].y;

    switch (PLACE_ROW(place)) {
        case 0:
            count = Duelist[0].hand_count;
            if (count > 10) count = 10;
            if (count <= 5) x = DuelFieldState.cursor_hand_card * 32 + 69;
            else x = 128 / (s32)(count - 1) * DuelFieldState.cursor_hand_card + 69;
            y = 119;
            break;
        case 2:
            if (FieldView.view == FIELD_VIEW_MIDDLE) {
                if (PLACE_COLUMN(place) == 8) y = 55;
                else y = field_positions_9[0][PLACE_COLUMN(place)].y;
            }
            break;
        case 3:
            if (FieldView.view == FIELD_VIEW_MIDDLE) {
                y = 15;
                if (PLACE_COLUMN(place) == 0) y = 47;
            }
            break;
        case 5:
            count = Duelist[1].hand_count;
            if (count > 10) count = 10;
            if (count <= 5) x = 184 - DuelFieldState.cursor_hand_card * 32;
            else x = 184 - 128 / (s32)(count - 1) * DuelFieldState.cursor_hand_card;
            y = 0;
            break;
    }
    return POSITION(x, y);
}
