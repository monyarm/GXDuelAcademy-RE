#include "global.h"
#include "strings/system_string.h"

/* The shop menu id selects a pair of adjacent option strings; the second string is
   passed as an offset from the first so the compiler keeps the original single
   string literal pool entry plus runtime add (byte-identical codegen). */
#ifdef REGION_JP
#define PACK_SECOND_OFFSET     14
#define YES_SECOND_OFFSET      6
#define YES_I_DO_SECOND_OFFSET 6
#define PASSWORD_SECOND_OFFSET 234
#else
#define PACK_SECOND_OFFSET     16
#define YES_SECOND_OFFSET      4
#define YES_I_DO_SECOND_OFFSET 12
#define PASSWORD_SECOND_OFFSET 210
#endif

void F_080D9398(u16 menu_id) {
    switch (menu_id - 4) {
        case 0:
            CardShopDialogueOptions((u32)str_select_a_pack, (u32)str_select_a_pack + PACK_SECOND_OFFSET);
            return;
        case 1:
        case 4:
        case 6:
            CardShopDialogueOptions((u32)str_yes, (u32)str_yes + YES_SECOND_OFFSET);
            return;
        case 7:
            CardShopDialogueOptions((u32)str_yes_i_do, (u32)str_yes_i_do + YES_I_DO_SECOND_OFFSET);
            return;
        case 8:
            CardShopDialogueOptions((u32)str_use_password_machine,
                                    (u32)str_use_password_machine + PASSWORD_SECOND_OFFSET);
            return;
        case 2:
        case 3:
        case 5:
            return;
        default:
            return;
    }
}
