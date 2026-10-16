#include "global.h"

extern u32 str_select_a_pack;
extern u32 str_use_password_machine;
extern u32 str_yes;
extern u32 str_yes_i_do;

void F_080D9398(u16 a0) {
    switch (a0 - 4) {
        case 0:
            CardShopDialogueOptions(&str_select_a_pack, (u32)&str_select_a_pack + 16);
            return;
        case 1:
        case 4:
        case 6:
            CardShopDialogueOptions(&str_yes, (u32)&str_yes + 4);
            return;
        case 7:
            CardShopDialogueOptions(&str_yes_i_do, (u32)&str_yes_i_do + 12);
            return;
        case 8:
            CardShopDialogueOptions(&str_use_password_machine, (u32)&str_use_password_machine + 210);
            return;
        case 2:
        case 3:
        case 5:
            return;
        default:
            return;
    }
}
