#include "global.h"
#include "structs/Tutorial.h"

void LoadDuelistPortraitObj(u16 duelist, u32 expression);
void DrawObjFrame(void);
void InitTutorialTextScreen(void);

void StartTutorial(u16 duelist, const char *text) {
    Tutorial.portrait = (Tutorial.portrait & 0xF7F) | 0x80;
    Tutorial.portrait = (Tutorial.portrait & 0xF80) | (duelist & 0x7F);
    LoadDuelistPortraitObj(duelist, 0);
    DrawObjFrame();
    InitTutorialTextScreen();
    Tutorial.state = 0;
    Tutorial.running = 1;
    Tutorial.text = text;
}
