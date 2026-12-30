#ifndef SCREEN_WORK_H
#define SCREEN_WORK_H

#include "structs/Date.h"
#include "structs/ObjAnime.h"

/* the calendar's use of the shared work area */
/* how it moves to another day */
enum CalendarMove
{
    MOVE_WEEK_BACK,
    MOVE_WEEK_ON,
    MOVE_DAY_BACK,
    MOVE_DAY_ON,
    MOVE_MONTH_ON,
    MOVE_MONTH_BACK,
};
typedef enum CalendarMove CalendarMove32 __attribute__((mode(SI)));

/* what DrawPdaCalendarDayRecord draws next, one part per frame */
enum DayTextStep
{
    DAY_TEXT_DATE,
    DAY_TEXT_WHOLE_DAY,
    DAY_TEXT_AM,
    DAY_TEXT_PM,
    DAY_TEXT_NIGHT,
    DAY_TEXT_DONE = 6,
} __attribute__((packed));

struct CalendarScreen
{
    u32 today_day;
    struct Date today;
    u32 first_shown;
    struct Date first_shown_date;
    u32 last_shown;
    struct Date last_shown_date;
    u32 day;
    u32 first_day;
    struct Date month;
    struct Date first;
    u8 text_shown:1; /* what happens on the day; it has the keys */
    enum DayTextStep text_step:4;
    u8 unused_28_5:3;
    u8 unused_29;
    u16 text_height;
    u16 text_top;
    u8 unused_2E[2];
};

/* what the name entry's cursor is on */
enum NameEntryCursor
{
    NAME_CURSOR_LETTER,
    NAME_CURSOR_WIDE_LETTER,
    NAME_CURSOR_WORD,
    NAME_CURSOR_BUTTON,
    NAME_CURSOR_PAGE_WHEEL,
    NAME_CURSOR_TURNING_WHEEL
} __attribute__((packed));

/* the name entry's use of the shared work area */
/* the buttons below the letters */
enum NameEntryButton
{
    NAME_BUTTON_NONE,
    NAME_BUTTON_DELETE,
    NAME_BUTTON_END
};
typedef enum NameEntryButton NameEntryButton8 __attribute__((mode(QI)));

struct NameEntryScreen
{
    u8 may_cancel:1;
    u8 cancelled:1;
    NameEntryButton8 button:2; /* the chosen one, 0 for none */
    u8 on_page_wheel:1;
    u8 wheel_turn:2;   /* 1 to the previous page, 2 to the next */
    u16 page:4;        /* 0 to 5 are keyboards, the others lists of words */
    u16 button_page:4; /* the page when a button was chosen */
    u8 text_box_shown:1;
    enum NameEntryCursor cursor:4;
    u16 length:4;
    u8 unused_3;
    u8 name[8];
    u8 unused_C[8];
    u16 column:6;
    u16 row:4;
    u16 unused_14_10:6;
    u8 unused_16[2];
    struct ObjAnime objects[3];
};
#define IS_WORD_PAGE(page)        ((u32)(page) > 5)
#define IS_WIDE_LETTER_PAGE(page) (1 << (page) & 0xFFFF & ~(1 << 3)) /* all keyboards but the fourth */

/* of the pictures before the title screen's menu */
enum TitleIntroPart
{
    INTRO_RISE = 0, /* the front picture rises, the scenery behind it slowly */
    INTRO_REST = 1,
    INTRO_FALL = 2, /* all of it falls out of the screen, and another picture comes from above */
    INTRO_TO_WHITE = 3,
    INTRO_FROM_WHITE = 4,
    INTRO_SCROLL = 5, /* the logo and the scenery come into place */
    INTRO_LOAD_MENU = 6,
    INTRO_OVER = 7,
};
typedef enum TitleIntroPart TitleIntroPart16 __attribute__((mode(HI)));

/* that of the title screen (0x58 bytes: it writes 4 past the work area) */
struct TitleScreen
{
    u16 has_save; /* the menu has a second entry */
    u16 choice;   /* enum TitleChoice of the menu; before the menu: the pictures were skipped */
    u16 frames;   /* since the choice */
    u16 scroll:9;
    u16 unused_6_9:7;
    u16 menu_shown;
    TitleIntroPart16 intro_part;
    u16 intro_frame;     /* of the part */
    u16 palette_running; /* the scenery changes to the next time of day */
    u8 palette:2;
    u8 palette_step:6;
    u8 unused_11;
    u16 palette_frames;
    u16 day_cycles:2; /* completed scenery cycles (morning to night) */
    u16 unused_14_2:14;
    u16 menu_over_white; /* the title intro skips to the menu over white (RunTitleIntro) */
    u8 step;             /* of the change to the menu */
    u8 unused_19[3];
    struct ObjAnime objects[3];
};
ASSERT_SIZE(TitleScreen, 0x58);

/* RunPasswordMessage's box: what follows when it is closed */
enum PasswordBox
{
    PASSWORD_BOX_STOP = 0, /* whether to stop entering it */
    PASSWORD_BOX_BUY = 1,  /* yes, no or the card's details */
    PASSWORD_BOX_MESSAGE = 2,
};
typedef enum PasswordBox PasswordBox8 __attribute__((mode(QI)));

/* the texts of password_messages */
enum PasswordMessage
{
    PASSWORD_UNKNOWN = 1,
    PASSWORD_BLOCKED = 2,
    PASSWORD_USED = 3,
    PASSWORD_OPTIONS = 4, /* yes, no, details */
};

enum PasswordStep
{
    PASSWORD_ENTER = 0,
    PASSWORD_ALL_DIGITS = 1, /* all eight are entered: A confirms */
    PASSWORD_CHECK = 2,
    PASSWORD_ACCEPTED = 3,
    PASSWORD_ASK_TO_BUY = 4,
    PASSWORD_REFUSED = 5,
};
typedef enum PasswordStep PasswordStep16 __attribute__((mode(HI)));

/* that of the password machine */
struct PasswordScreen
{
    u8 digits[8];
    u8 cursor:4;
    u8 last:4; /* the last one entered or chosen so far */
    u8 unused_9;
    u16 card;
    u32 price;
    enum PasswordMessage message:4;
    u8 showing_card:1;
    u8 box_shown:1;
    u8 picker_shown:1;
    u8 points_shown:1;
    PasswordBox8 box:4;
    u32 screen_step:8 __attribute__((packed));
    PasswordStep16 step:8 __attribute__((packed));
    u16 card_step:8 __attribute__((packed)); /* of OfferPasswordCard or ShowPasswordCard */
    u8 unused_14_4:4;
    u8 unused_15;
    u16 frames;
};
ASSERT_SIZE(PasswordScreen, 24);

enum ActivationSettingStep
{
    SETTINGS_IDLE = 0,
    SETTINGS_CURSOR_UP = 1, /* the cursor moves to the next line shown */
    SETTINGS_CURSOR_DOWN = 2,
    SETTINGS_LIST_UP = 3, /* the list moves under the cursor */
    SETTINGS_LIST_DOWN = 4,
} __attribute__((packed));

/* the dialog that sets when a card asks to be activated (str_activation_setting) */
struct ActivationSettingScreen
{
    enum ActivationSettingStep step;
    u8 in_duel:1;
    u8 unused_1_1:7;
    u16 row;          /* chosen, of the list; DrawActivationSettingRow draws at it */
    u8 cursor_line:4; /* where the row is shown: 1 to 3 */
    u8 unused_4_4:4;
    u16 scroll_y;
    u16 card:12;
    u16 unused_8_12:4;
    u8 unused_A[2];
    u32 allowed;  /* a bit per enum CardEffectEvent: those the card's effects can answer */
    u32 settings; /* and those it asks at */
    /* a name too long for its line runs through it (ScrollRunningText) */
    u8 name_scroll;
    u8 name_width;  /* in tiles */
    u8 name_column; /* the next one to draw */
    u8 name_runs:1;
    u8 limit:2; /* of the card, which the name blinks in the color of; 0 for none */
    u8 unused_17_3:5;
    u16 frames;
    u8 unused_1A[2];
};
ASSERT_SIZE(ActivationSettingScreen, 0x1C);

/* that of the screen that shows any card and switches the language (UpdateLanguageSelect) */
struct LanguageSelectScreen
{
    u16 card;
    u8 unused_2[2];
};
ASSERT_SIZE(LanguageSelectScreen, 4);

/* The work area's memory is laid out as one of these screens at a time; TitleScreen is also a view of it
   but is 4 bytes longer than the 0x54-byte area. */
union ScreenWorkScreens
{
    struct NameEntryScreen name_entry;
    struct CalendarScreen calendar;
    struct PasswordScreen password;
    struct ActivationSettingScreen activation;
    struct LanguageSelectScreen language_select;
    u8 bytes[0x54];
};
STATIC_ASSERT(sizeof(union ScreenWorkScreens) == 0x54, ScreenWorkScreens_has_another_size);

struct ScreenWork
{
    union ScreenWorkScreens screens;
};
ASSERT_SIZE(ScreenWork, 0x54);

extern struct ScreenWork ScreenWork;

#define CALENDAR_SCREEN           ((struct CalendarScreen *)&ScreenWork)
#define NAME_ENTRY_SCREEN         ((struct NameEntryScreen *)&ScreenWork)
#define TITLE_SCREEN              ((struct TitleScreen *)&ScreenWork)
#define PASSWORD_SCREEN           ((struct PasswordScreen *)&ScreenWork)
#define LANGUAGE_SELECT_SCREEN    ((struct LanguageSelectScreen *)&ScreenWork)
#define ACTIVATION_SETTING_SCREEN ((struct ActivationSettingScreen *)&ScreenWork)

/* the same memory: the BG offset of each screen line, which a handler of the HBlank interrupt sets */
extern u16 LineScroll[240];

#endif
