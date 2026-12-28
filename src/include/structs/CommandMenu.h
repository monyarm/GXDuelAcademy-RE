#ifndef COMMAND_MENU_H
#define COMMAND_MENU_H

/* the menu of what the player can do with a card on the field (RunCommandMenu) */
struct CommandMenu
{
    u8 closing_step; /* starts at 1, without the wait, when the player cancels */
    u8 open_frames;  /* how far it has opened */
    u8 wait;
    u8 unused_3;
    u16 width; /* of the longest text */
    u16 count;
};
ASSERT_SIZE(CommandMenu, 8);

extern struct CommandMenu CommandMenu;

/* the frames it takes to open or close */
#define COMMAND_MENU_FRAMES (16 >> (SAVE_ANIMATION_SPEED + 1))

#endif
