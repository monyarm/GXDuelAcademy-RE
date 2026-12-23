#ifndef SCREEN_WORK_H
#define SCREEN_WORK_H

#include "structs/Date.h"
#include "structs/ObjAnime.h"

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct ScreenWork
{
    u32 unk_0_0:4;
    u8 unk_0_4:4;
    u8 unk_1_0:7;
    u8 unk_0_15:1; /* a text box is open (name entry) */
    u16 unk_2;
    u16 date_year:6; /* a struct Date without its padding */
    u16 date_month:4;
    u16 date_day:6;
    u16 unk_6_0:9;
    u16 unk_6_9:7;
    u32 unk_8_0:12;
    u32 unk_8_12:4;
    u16 unk_A;
    u32 unk_C_0:17;
    u32 unk_C_17:1;
    u32 unk_C_18:14;
    u32 unk_10_0:12;
    u32 unk_10_12:8;
    u32 unk_10_20:12;
    u16 unk_14_0:6;
    u16 unk_14_6:4;
    u16 unk_14_10:6;
    u16 unk_16;
    struct ObjAnime objects[3];
}; /* size 0x54 */

extern struct ScreenWork ScreenWork;

/* the calendar's use of the same memory */
struct CalendarScreen
{
    u8 unk_0[0x18];
    u32 day;           /* the number of a day in the month shown */
    u32 first_day;     /* of the first day in the grid */
    struct Date month; /* the month shown */
    struct Date first; /* the first day in the grid */
};
#define CALENDAR_SCREEN ((struct CalendarScreen *)&ScreenWork)

#endif
