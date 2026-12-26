#include "global.h"
#include "game/steps.h"
#include "structs/SysState.h"

s32 OpenSideDeckEditor();

DEFINE_OPEN_AND_RUN(RunSideDeckEditor, OpenSideDeckEditor(), RunSideDeckEditorSteps)
