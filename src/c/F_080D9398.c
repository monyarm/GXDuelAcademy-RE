#include "global.h"
#include "strings/system_string.h"

void F_080D9398(u16 menu_id) {
    switch (menu_id - 4) {
        case 0:
            CardShopDialogueOptions((u32)str_select_a_pack, (u32)str_use_password_machine);
            return;
        case 1:
        case 4:
        case 6:
            CardShopDialogueOptions((u32)str_yes, (u32)str_no);
            return;
        case 7:
            CardShopDialogueOptions((u32)str_yes_i_do, (u32)str_no_i_dont);
            return;
        case 8:
            CardShopDialogueOptions((u32)str_use_password_machine, (u32)str_exit_shop);
            return;
        case 2:
        case 3:
        case 5:
            return;
        default:
            return;
    }
}
