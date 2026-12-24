#ifndef DEBUG_MENU_H
#define DEBUG_MENU_H

/* the debug menu's choices */
struct DebugMenu
{
    u8 row:3; /* 0 link duel, 1 CPU duel, 2 duel puzzle, ... */
    u8 unk_0_3:5;
    u8 unk_1;
    u16 duelist;
    u16 story_duel;
    u16 values[7]; /* what is chosen in each row */
};
ASSERT_SIZE(DebugMenu, 0x14);

extern struct DebugMenu DebugMenu;

#endif
