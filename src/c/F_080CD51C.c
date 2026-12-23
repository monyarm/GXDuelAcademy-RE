#include "global.h"
#include "structs/SaveData.h"

struct NewDay
{
    u32 day:16;
    u32 period:2;
    u32 character:5;
    u32 unk_0_23:5;
    u32 unk_0_28:3;
    u32 unk_0_31:1;
    u32 kind:4;
    u32 unk_4_4:12;
    u32 unk_6_0:1;
    u32 unk_6_1:15;
};
u16 F_080E63BC(struct NewDay *day);

/* writes a duel with a character on a day into the calendar */
u16 F_080CD51C(u32 day, u32 period, u32 character, u32 a3) {
    struct NewDay new_day;

    new_day.day = (u16)(day + 64);
    new_day.period = period;
    new_day.character = (u16)character;
    new_day.unk_0_23 = (u16)a3;
    new_day.unk_0_28 = 1;
    new_day.kind = 3;
    new_day.unk_6_1 = 0x1F1;
    new_day.unk_4_4 = 0;
    return F_080E63BC(&new_day);
}
