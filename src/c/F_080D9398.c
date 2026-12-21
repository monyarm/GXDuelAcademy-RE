#include "global.h"
#include "strings/system_string.h"

/* The shop menu id selects a pair of adjacent option strings; the second string is
   passed as an offset from the first so the compiler keeps the original single
   string literal pool entry plus runtime add (byte-identical codegen). */
void F_080D9398(u16 menu_id) {
    switch (menu_id - 4) {
        case 0:
            CardShopDialogueOptions((u32)str_select_a_pack, (u32)str_select_a_pack + 16);
            return;
        case 1:
        case 4:
        case 6:
            CardShopDialogueOptions((u32)str_yes, (u32)str_yes + 4);
            return;
        case 7:
            CardShopDialogueOptions((u32)str_yes_i_do, (u32)str_yes_i_do + 12);
            return;
        case 8:
            CardShopDialogueOptions((u32)str_use_password_machine, (u32)str_use_password_machine + 210);
            return;
        case 2:
        case 3:
        case 5:
            return;
        default:
            return;
    }
}
