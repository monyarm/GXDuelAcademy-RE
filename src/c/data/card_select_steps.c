#include "global.h"
#include "game/steps.h"
#include "game/obj_frame.h"

u16 FadeInCardList(void);
u16 CardSelectionScreenMainLoop(void);
u16 FadeOutCardList(void);
u16 CloseCardList(void);

/* RunDeckEditorSteps */
const StepFunc deck_editor_steps[] = {
    FadeInCardList, CardSelectionScreenMainLoop, FadeOutCardList, CloseCardList, NULL,
};

/* RunTrunkListSteps */
const StepFunc trunk_list_steps[] = {
    FadeInCardList, CardSelectionScreenMainLoop, FadeOutCardList, CloseCardList, NULL,
};

/* RunSideDeckEditorSteps */
const StepFunc side_deck_editor_steps[] = {
    FadeInCardList, CardSelectionScreenMainLoop, FadeOutCardList, CloseCardList, NULL,
};

/* the four corners of the cursor F_080B0D7C draws, in three sizes */
const struct ObjFrame card_cursor_frames[] = {
    {
        4,
        {
            {0, 0, 0, 0, 1, 0, 0},
            {1, 9, 0, 0, 1, 0, 0},
            {32, 0, 10, 0, 1, 0, 0},
            {33, 9, 10, 0, 1, 0, 0},
        },
    },
    {
        4,
        {
            {0, 1, 1, 0, 0, 0, 0},
            {1, 8, 1, 0, 0, 0, 1},
            {32, 1, 9, 0, 0, 0, 2},
            {33, 8, 9, 0, 1, 0, 0},
        },
    },
    {
        4,
        {
            {0, 2, 2, 0, 0, 0, 0},
            {1, 7, 2, 0, 0, 0, 1},
            {32, 2, 8, 0, 0, 0, 2},
            {33, 7, 8, 0, 1, 0, 0},
        },
    },
};
