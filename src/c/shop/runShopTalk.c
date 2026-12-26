#include "global.h"
#include "structs/ShopState.h"
void *IsDialogueTalking(void);
void DrawShopkeeperFace(u32, u32, u32);
s32 DialogUpdateAndCheckBusy(void);

s32 RunShopTalk(void) {
    if (IsDialogueTalking() != NULL) {
        ShopState.speaking = 1;
    } else {
        ShopState.speaking = 0;
        ShopState.mouth_frame = 0;
        DrawShopkeeperFace(ShopState.expression, ShopState.eye_frame, 0);
    }
    if (DialogUpdateAndCheckBusy()) {
        ShopState.speaking = 0;
        ShopState.mouth_frame = 0;
        DrawShopkeeperFace(ShopState.expression, ShopState.eye_frame, 0);
        return 1;
    }
    return 0;
}
