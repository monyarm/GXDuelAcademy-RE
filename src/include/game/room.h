#ifndef GAME_ROOM_H
#define GAME_ROOM_H

#include "event_commands.h"
#include "structs/SysState.h"

/* what the menu of one's room offers (room_menu_options) */
enum RoomOption
{
    ROOM_OPTION_USE_PDA = 1,
    ROOM_OPTION_SLEEP = 2,
    ROOM_OPTION_TUTORIAL = 3,
    ROOM_OPTION_TIMED_DUEL = 4,
    ROOM_OPTION_CANCEL = 5,
};

/* what the player thinks at the end of a visit, or before going to bed (RoomState.message): texts of the pool */
enum RoomEndMessage
{
    MESSAGE_TOMORROW_IS_SATURDAY = 50,
    MESSAGE_TOMORROW_IS_SUNDAY = 51,
    MESSAGE_TIRED = 52,
    MESSAGE_PLANS_TODAY = 90,
    MESSAGE_TOO_NERVOUS = 91,
};
typedef enum RoomEndMessage RoomEndMessage16 __attribute__((mode(HI)));

/* The steps of night_room_steps (SysState.step_1), the visit of the player's own room that ends the day. */
enum NightRoomStep
{
    NIGHT_ROOM_INIT,
    NIGHT_ROOM_LOAD_SCREEN,
    NIGHT_ROOM_FADE_IN,
    NIGHT_ROOM_THOUGHT,
    NIGHT_ROOM_END_VISIT,
    NIGHT_ROOM_YOU_HAVE_MAIL,
    NIGHT_ROOM_SHOW_MENU,
    NIGHT_ROOM_CHOOSE,
    NIGHT_ROOM_CLOSE_LETTERBOX,
    NIGHT_ROOM_MENU_INPUT,
    NIGHT_ROOM_PDA,
    NIGHT_ROOM_PUZZLE_MENU,
    NIGHT_ROOM_TIMED_DUELS,
    NIGHT_ROOM_WEEKEND,
    NIGHT_ROOM_START_AGAIN,
    NIGHT_ROOM_ADVANCE_TIME,
    NIGHT_ROOM_END_DAY = 23,
};

/* what the running step, which must then return 1, is followed by */
#define NEXT_NIGHT_ROOM_STEP(step) SysState.step_1 = (step) - 1

/* the first halfword of a command of an event script */
struct EventCommand
{
    CommandId16 opcode:12;
    u8 halfwords:4; /* of the whole command */
};

/* an immediate command has this bit of its opcode set; the rest indexes the handler table */
#define ROOM_COMMAND_IMMEDIATE     0x800
#define ROOM_COMMAND_INDEX(opcode) ((opcode) & 0x7FF)

/* the size of the message window, in tiles, for DrawMessageWindow */
#define WINDOW_SIZE(width, height) ((u16)(width) | (height) << 16)
#define FULL_WINDOW                WINDOW_SIZE(30, 9)

void LoadMessageWindow(s32 set);
void DrawMessageWindow(u32 size, u16 clear);

#endif
