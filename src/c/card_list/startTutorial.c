#include "global.h"
#include "structs/Tutorial.h"

void LoadDuelistPortraitObj(u16 duelist, u32 expression);
void DrawObjFrame(void);
void F_080BA538(void);

void StartTutorial(u16 duelist, void *unk) {
    Tutorial.portrait = (Tutorial.portrait & 0xF7F) | 0x80;
    Tutorial.portrait = (Tutorial.portrait & 0xF80) | (duelist & 0x7F);
    LoadDuelistPortraitObj(duelist, 0);
    DrawObjFrame();
    F_080BA538();
    Tutorial.hand_step = 0;
    Tutorial.running = 1;
    Tutorial.unk_C = unk;
}
