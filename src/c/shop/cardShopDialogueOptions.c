#include "global.h"
#include "game/text.h"
#include "structs/ShopState.h"
#include "structs/TextState.h"

void CardShopDialogueOptions(u32 a0, u32 a1) {
    TextState.large = 1;
    InitTextCanvas(28, 2);
    DrawText(1, 1, TEXT_SHADOW | 1, a0);
    CopyTextToBg(BG_TILE_ADDRESS(3, 20), 0);
    TextState.large = 1;
    InitTextCanvas(28, 2);
    DrawText(1, 1, TEXT_SHADOW | 1, a1);
    CopyTextToBg(BG_TILE_ADDRESS(3, 76), 0);
    DrawYesNoAnswers(ShopState.yes_no_choice);
}
