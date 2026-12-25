#ifndef GAME_CUTIN_H
#define GAME_CUTIN_H

#include "structs/DuelFieldState.h"

/* what a cut-in keeps in the shared fields of DuelFieldState */
#define CUTIN_TEXT_SPRITES DuelFieldState.scratch   /* the width of its text, in sprites of 32 pixels */
#define CUTIN_TEXT_SPOKEN  DuelFieldState.scratch_2 /* how much of it, in pixels, the duelist has said */
#define CUTIN_BACKDROP_X   DuelFieldState.scratch_3

/* the window over the screen the cut-in is seen through */
#define SHOW_ROWS(top, bottom) REG_WIN0V = (u8)(bottom) | (u8)(top) << 8

static inline struct ObjAnime *GetFieldObject(u32 i) {
    return &DuelFieldState.objects[i];
}

/* loads the text of a cut-in as sprites */
void LoadCutInText(const char *text);
/* slides it through; 1 at the end */
u16 SlideCutInText(void);
/* the two kinds of pictures: the duelist slides in and talks, or shakes; 1 at the end */
u16 ShowTalkingCutIn(u32 character);
u16 ShowShakingCutIn(void);

#endif
