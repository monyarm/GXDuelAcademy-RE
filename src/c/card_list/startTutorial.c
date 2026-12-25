#include "global.h"
#include "structs/Tutorial.h"

void LoadDuelistPortraitObj(u16 duelist, u32 expression);
void DrawObjFrame(void);
void InitTutorialTextScreen(void);

void StartTutorial(u16 duelist, const char *text) {
    SET_TUTORIAL_PORTRAIT_LOADED();
    SET_TUTORIAL_PORTRAIT(duelist);
    LoadDuelistPortraitObj(duelist, 0);
    DrawObjFrame();
    InitTutorialTextScreen();
    Tutorial.state = 0;
    Tutorial.running = 1;
    Tutorial.text = text;
}
