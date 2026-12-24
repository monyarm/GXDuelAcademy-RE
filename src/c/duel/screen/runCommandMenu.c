#include "global.h"
#include "structs/DuelState.h"

u16 OpenCommandMenu(u16);
s32 CommandMenuKeys(u16 choices);
u16 CloseCommandMenu(u16);

/* 2 once a command is chosen */
s32 RunCommandMenu(void) {
    s32 result;

    switch (DuelState.command_menu_step) {
        case 1:
            if (OpenCommandMenu(DuelState.commands)) DuelState.command_menu_step++;
            return 0;
        case 2:
            result = CommandMenuKeys(DuelState.commands);
            if (result == -1) DuelState.command_menu_step++;
            else if (result == 1) DuelState.command_menu_step = 4;
            break;
        case 3:
            if (CloseCommandMenu(DuelState.commands)) DuelState.command_menu_step = 0;
            break;
        case 4:
            if (CloseCommandMenu(DuelState.commands)) {
                DuelState.command_menu_step = 0;
                return 2;
            }
            break;
    }
    return 0;
}
