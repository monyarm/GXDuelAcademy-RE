#include "global.h"
#include "game/steps.h"
#include "game/obj_frame.h"

u16 FadeInCardList(void);
u16 RunDeckListFrame(void);
u16 FadeOutCardList(void);
u16 CloseCardList(void);

/* RunDeckEditorSteps */
const StepFunc deck_editor_steps[] = {
    FadeInCardList, RunDeckListFrame, FadeOutCardList, CloseCardList, NULL,
};

/* RunTrunkListSteps */
const StepFunc trunk_list_steps[] = {
    FadeInCardList, RunDeckListFrame, FadeOutCardList, CloseCardList, NULL,
};

/* RunSideDeckEditorSteps */
const StepFunc side_deck_editor_steps[] = {
    FadeInCardList, RunDeckListFrame, FadeOutCardList, CloseCardList, NULL,
};

/* the four corners of the cursor DrawListBoxCursor draws, in three sizes */
const struct ObjFrame list_box_cursor_frames[] = {
    {
        4,
        {0},
        {
            {0, 0, 0, OBJ_16x16},
            {1, 9, 0, OBJ_16x16},
            {32, 0, 10, OBJ_16x16},
            {33, 9, 10, OBJ_16x16},
        },
    },
    {
        4,
        {0},
        {
            {0, 1, 1, OBJ_8x8},
            {1, 8, 1, OBJ_16x8},
            {32, 1, 9, OBJ_8x16},
            {33, 8, 9, OBJ_16x16},
        },
    },
    {
        4,
        {0},
        {
            {0, 2, 2, OBJ_8x8},
            {1, 7, 2, OBJ_16x8},
            {32, 2, 8, OBJ_8x16},
            {33, 7, 8, OBJ_16x16},
        },
    },
};
