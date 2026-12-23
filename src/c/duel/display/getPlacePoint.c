#include "global.h"
#include "structs/MapMenu.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldPosition.h"

extern const struct FieldPosition field_positions_5[][9];

#define PLACE_ROW(place)    ((u8)((place) >> 8))
#define PLACE_COLUMN(place) ((u8)(place))

/* the point of a place (row << 8 | column) on the screen; rows 0 and 5 are the hands, whose cards move together */
u32 GetPlacePoint(u16 place) {
    u32 count;
    u16 x = field_positions_5[PLACE_ROW(place) - 1][PLACE_COLUMN(place)].x;
    u16 y = field_positions_5[PLACE_ROW(place) - 1][PLACE_COLUMN(place)].y;

    switch (PLACE_ROW(place)) {
        case 0:
            count = Duelist[0].hand_count;
            if (count > 10) count = 10;
            if (count <= 4) x = DuelFieldState.unk_2A * 27 + 69;
            else x = 104 / (s32)(count - 1) * DuelFieldState.unk_2A + 69;
            y = 97;
            break;
        case 5:
            count = Duelist[1].hand_count;
            if (count > 10) count = 10;
            if (count <= 4) x = 152 - DuelFieldState.unk_2A * 16;
            else x = 152 - 64 / (s32)(count - 1) * DuelFieldState.unk_2A;
            y = 4;
            break;
    }
    return x | y << 16;
}
