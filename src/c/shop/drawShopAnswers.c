#include "global.h"
#include "strings/system_string.h"
#include "structs/ShopState.h"

void DrawShopAnswers(u16 substep) {
    switch (substep) {
        case SHOP_MENU:
            CardShopDialogueOptions((u32)str_select_a_pack, (u32)str_use_password_machine);
            return;
        case SHOP_ASK_LEAVE:
        case SHOP_ASK_STOP_BUYING:
        case SHOP_ASK_BUY:
            CardShopDialogueOptions((u32)str_yes, (u32)str_no);
            return;
        case SHOP_ASK_ANYTHING_ELSE:
            CardShopDialogueOptions((u32)str_yes_i_do, (u32)str_no_i_dont);
            return;
        case SHOP_SOLD_OUT_MENU:
            CardShopDialogueOptions((u32)str_use_password_machine, (u32)str_exit_shop);
            return;
    }
}
