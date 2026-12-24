#include "global.h"
#include "game/bg.h"
#include "game/card_list.h"
#include "structs/Tutorial.h"

u32 InitCardListScreen(u32 type, u32 a1, void *a2, u32 a3);
void F_080B5AA0(void);
s32 F_080BACC0(void);
void F_080BB228(void);
u16 F_08087E6C(void);
void F_080B3884(void);
void F_080B002C(void);
void DrawCardListSprites(void);
void F_080861A8(void);

/* opens a card list; the deck editor's (0) forgets the tutorial */
u32 F_080896A4(u16 type, u16 a1, void *a2, u16 a3) {
    if (type == 0) FastClearMemory(&Tutorial, sizeof Tutorial);
    return InitCardListScreen(type, a1, a2, a3);
}

/* one frame of the deck editor's card list, or of the tutorial running over it */
s32 F_080896D8(void) {
    u16 result = 0;

    if (CardListQueue.unk_0_1) {
        F_080B5AA0();
        return 0;
    }
    if (Tutorial.running) {
        if (F_080BACC0()) Tutorial.running = 0;
    } else {
        F_080BB228();
        result = F_08087E6C();
    }
    F_080B3884();
    F_080B002C();
    DrawCardListSprites();
    F_080861A8();
    return result;
}
