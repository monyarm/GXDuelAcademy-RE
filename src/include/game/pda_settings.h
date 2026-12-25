#ifndef GAME_PDA_SETTINGS_H
#define GAME_PDA_SETTINGS_H

#include "game/gfx.h"
#include "structs/PdaSettings.h"

/* the rows of the settings page; only the Japanese game has the last one, the language of the card names */
#define SETTINGS_COUNT (IS_JAPANESE_ROM() ? 5 : 4)
#define SETTING_HEIGHT 16
#define SETTINGS_TOP   22
/* the lines the rows leave free are shared out above, between and below them */
#define SETTINGS_GAP ((IS_JAPANESE_ROM() ? 30 : 46) / (IS_JAPANESE_ROM() ? 6 : 5))

#endif
