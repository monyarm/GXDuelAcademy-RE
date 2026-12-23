#include "global.h"
#include "structs/MapMenu.h"
#include "structs/EndingScreen.h"

typedef const void *const CardRotation[12];

extern CardRotation scene_card_rotation_back, scene_card_rotation_winged_kuriboh;
extern const void *const *const card_rotation_table[];
void F_080DA51C(u32, u32, u32, const void *scene, u32);

/* one frame of the turning card: its back, then the next card's front, each for 12 frames */
void DrawEndingTurningCard(void) {
    s32 side = (u16)(EndingScreen.frame / 12u);
    const void *const *pictures;

    if (!(side & 1)) {
        pictures = scene_card_rotation_back;
        if (EndingScreen.unk_2 == 2 && EndingScreen.frame % 12u == 11) EndingScreen.unk_5 |= 2;
    } else if (EndingScreen.unk_5 & 2) {
        pictures = scene_card_rotation_winged_kuriboh;
        if (EndingScreen.frame % 12u == 11) EndingScreen.unk_5 |= 4;
    } else pictures = card_rotation_table[EndingScreen.order[side / 2 % 70]];
    F_080DA51C(0, 16, 1, pictures[EndingScreen.frame % 12u], 0x1E00);
    EndingScreen.frame++;
}
