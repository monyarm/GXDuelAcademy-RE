#ifndef DEBUG_MENU_H
#define DEBUG_MENU_H

/* the rows of the debug menu; the first five have the numbers of their enum DuelKind */
enum DebugRow
{
    DEBUG_ROW_LINK_DUEL = 1,
    DEBUG_ROW_CPU_DUEL = 2,
    DEBUG_ROW_DUEL_PUZZLE = 3,
    DEBUG_ROW_TUTORIAL = 4,
    DEBUG_ROW_PRACTICAL_EXAM = 5,
    DEBUG_ROW_STORY_DUEL = 6, /* opens a second screen */
};
typedef enum DebugRow DebugRow8 __attribute__((mode(QI)));

/* the debug menu's choices */
struct DebugMenu
{
    DebugRow8 row:3;
    u8 unused_0_3:5;
    u8 unused_1;
    u16 duelist;
    u16 story_duel;
    u16 values[7]; /* what is chosen in each row */
};
ASSERT_SIZE(DebugMenu, 0x14);

extern struct DebugMenu DebugMenu;

#endif
