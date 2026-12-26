#include "global.h"
#include "game/steps.h"
#include "structs/SysState.h"

s32 OpenDeckEditor(s32 a);

DEFINE_OPEN_AND_RUN(RunDeckEditor, OpenDeckEditor(0), RunDeckEditorSteps)
