#ifndef SCREEN_WORK_H
#define SCREEN_WORK_H

#include "structs/Date.h"
#include "structs/ObjAnime.h"

struct ScreenWork
{
    u32 unk_0_0:4;
    u8 unk_0_4:4;
    u8 unk_1_0:7;
    u8 text_box_open:1;
    u8 unk_2_0:4;
    u8 unk_2_4:4;
    u8 unk_3;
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
    u16 unk_14_0:2;
    u16 unk_14_2:4;
    u16 unk_14_6:4;
    u16 unk_14_10:6;
    u16 unk_16;
    struct ObjAnime objects[3];
};
ASSERT_SIZE(ScreenWork, 0x54);

extern struct ScreenWork ScreenWork;

/* the calendar's use of the same memory */
struct CalendarScreen
{
    u8 unk_0[4];
    struct Date today;
    u8 unk_8[0x10];
    u32 day;
    u32 first_day;
    struct Date month;
    struct Date first;
    u8 text_shown:1; /* what happens on the day; it has the keys */
    u8 unk_28_1:7;
    u8 unk_29;
    u16 text_height;
    u16 text_top;
    u8 unk_2E[2];
};
#define CALENDAR_SCREEN ((struct CalendarScreen *)&ScreenWork)

/* the name entry's use of it */
struct NameEntryScreen
{
    u8 unk_0_0:1;
    u8 unk_0_1:1;
    u8 unk_0_2:2;
    u8 unk_0_4:1;
    u8 unk_0_5:2;
    u16 unk_0_7:4; /* wraps after 15 */
    u16 unk_0_11:4;
    u8 text_box_shown:1;
    u8 unk_2_0:4;
    u8 length:4;
    u8 unk_3;
    u8 name[8];
    u8 unk_C[8];
    u16 column:6;
    u16 row:4;
    u16 unk_14_10:6;
    u8 unk_16[0x3E];
};
#define NAME_ENTRY_SCREEN ((struct NameEntryScreen *)&ScreenWork)

/* that of the title screen */
struct TitleScreen
{
    u16 has_save; /* the menu has a second entry */
    u16 choice;   /* of the menu: 0 or 1; before the menu: the pictures were skipped */
    u16 frames;   /* since the choice */
    u16 scroll:9;
    u16 unk_6_9:7;
    u16 menu_shown;
    u16 intro_part;
    u16 intro_frame;     /* of the part */
    u16 palette_running; /* the scenery changes to the next time of day */
    u8 palette:2;
    u8 palette_step:6;
    u8 unk_11;
    u16 palette_frames;
    u16 unk_14_0:2;
    u16 unk_14_2:14;
    u8 unk_16[2];
    u8 step; /* of the change to the menu */
    u8 unk_19[3];
    struct ObjAnime objects[3];
};
ASSERT_SIZE(TitleScreen, 0x58);
#define TITLE_SCREEN ((struct TitleScreen *)&ScreenWork)

/* that of the password machine */
struct PasswordScreen
{
    u8 digits[8];
    u8 cursor:4;
    u8 last:4; /* the last one entered or chosen so far */
    u8 unk_9[7];
    u8 unk_10_0:4;
    u8 unk_10_4:1;
    u8 unk_10_5:1;
    u8 unk_10_6:1;
    u8 unk_10_7:1;
    u8 unk_11;
    u16 unk_12_0:4;
    u16 step:8;
    u16 unk_12_12:4;
    u8 unk_14[2];
    u16 frames;
};
#define PASSWORD_SCREEN ((struct PasswordScreen *)&ScreenWork)

/* the dialog that sets when a card asks to be activated (str_activation_setting) */
struct ActivationSettingScreen
{
    u8 unk_0[6];
    u16 scroll_y;
    u16 card:12;
    u16 unk_8_12:4;
    u8 unk_A[2];
    u32 unk_C;
    u32 unk_10;
    u8 unk_14[3];
    u8 text_runs:1; /* ScrollRunningText */
    u8 blink:2;     /* the colour of the blinking part, 0 for none */
    u8 unk_17_3:5;
    u8 unk_18[4];
};
#define ACTIVATION_SETTING_SCREEN ((struct ActivationSettingScreen *)&ScreenWork)

/* and that of the list at 0x080BE000, whose map holds 18 of its rows */
struct RowListScreen
{
    u8 unk_0[0x2C];
    u16 top_row;
    u8 unk_2E[0x26];
};
#define ROW_LIST_SCREEN ((struct RowListScreen *)&ScreenWork)

#endif
