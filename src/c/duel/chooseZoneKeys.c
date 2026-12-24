#include "global.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

void F_08092210(void);
extern struct
{
    u8 unk_0;
} MovingCard;

/* the keys of a choice among 16 places, of which DuelState.unk_18_9 has a bit each: 1 chosen, -1 cancelled */
s32 ChooseZoneKeys(void) {
    u16 keys = SysState.keys_pressed;

    F_08092210();
    if (keys & KEY_UP) {
        while (!(DuelState.zone_choices >> ++DuelState.chosen_zone & 1));
    }
    if (keys & KEY_DOWN) {
        while (!(DuelState.zone_choices >> --DuelState.chosen_zone & 1));
    }
    if (keys & KEY_B) {
        DuelState.chosen_zone = 0;
        MovingCard.unk_0 = 1;
        return -1;
    }
    if (keys & KEY_A) return 1;
    return 0;
}
