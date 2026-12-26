#include "global.h"
#include "game/field.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

#define ALL_PLACES 0x3FFFFF

#define ADD_MARKED_PLACES(player, bits)                                        \
    if (DuelFieldState.marked_places & (bits) & MASK_BIT(i + (player) * 11)) { \
        switch (i) {                                                           \
            case 0:                                                            \
            case 1:                                                            \
            case 2:                                                            \
            case 3:                                                            \
            case 4:                                                            \
                place = FIELD_PLACE(player, ZONE_MONSTER, (u8)i);              \
                break;                                                         \
            case 5:                                                            \
            case 6:                                                            \
            case 7:                                                            \
            case 8:                                                            \
            case 9:                                                            \
                place = FIELD_PLACE(player, ZONE_SPELL_TRAP, (u8)(i - 5));     \
                break;                                                         \
            case 10:                                                           \
                place = FIELD_PLACE(player, ZONE_FIELD, 0);                    \
                break;                                                         \
        }                                                                      \
        DuelFieldState.places[DuelFieldState.place_count] = place;             \
        DuelFieldState.place_count++;                                          \
    }

/* marks places of the field, or takes the marks away */
void RunHighlightScreen(void) {
    s32 i;
    u16 place;
    u32 param = DuelState.screen_param;
    u32 add = HAS_BIT(param, 22);

    if (param == 0 || (param & ALL_PLACES) == 0) {
        DuelFieldState.marked_places = 0;
        DuelFieldState.place_count = 0;
    } else {
        if (add) DuelFieldState.marked_places |= param & ALL_PLACES;
        else {
            u32 old = DuelFieldState.marked_places & ALL_PLACES;

            DuelFieldState.marked_places = old & param;
        }
        FastClearMemory(DuelFieldState.places, 22);
        DuelFieldState.place_count = 0;
        for (i = 0; i < 11; i++) {
            ADD_MARKED_PLACES(0, 0x7FF)
            ADD_MARKED_PLACES(1, 0x3FF800)
        }
    }
    DuelState.screen_running = 0;
}
