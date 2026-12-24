#include "global.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/CommandMenu.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/TextState.h"
#include "strings/system_string.h"

extern const u8 ui_duel_slash[], ui_duel_command_icons[];
void CopyTextToObj(void *dst, u16 background);

/* the texts and icons of the commands in the mask */
void LoadCommandMenu(u16 commands) {
    u16 tile = 0x200;
    s32 i;

    FastClearMemory(&CommandMenu, sizeof(CommandMenu));
    DuelFieldState.flags |= FIELD_MARKS_HIDDEN;
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    for (i = 1; i < 16; i++) {
        if (commands >> i & 1) {
            const char *text;
            s32 width;

            switch (i) {
                case COMMAND_DETAILS:
                    text = str_detail_screen;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_DEFENSE_POSITION:
                    text = str_defense_position;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_ATTACK_POSITION:
                    text = str_attack_position;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_FLIP_SUMMON:
                    text = str_flip_summon_2;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_SET:
                    text = str_set;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_SUMMON:
                    text = ui_summon;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_ACTIVATE:
                    text = str_activate_effect;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_ATTACK:
                    text = ui_attack;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_DRAW:
                    text = str_draw;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_SURRENDER:
                    text = str_surrender;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_FUSION:
                    text = ui_fusion;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_SPECIAL_SUMMON:
                    text = str_special_summon_2;
                    width = GetTextWidth(text);
                    break;
                case COMMAND_ACTIVATION_SETTING:
                    text = str_activation_setting;
                    width = GetTextWidth(text);
                    break;
            }
            width += 3;
            if (width > CommandMenu.width) CommandMenu.width = width;
            InitTextCanvas(16, 2);
            DrawText(2, 2, 0x2001, text);
            DrawText(2, 2, 14, text);
            CopyTextToObj((u8 *)&OBJ_VRAM + tile * 32, 0);
            tile += 64;
            CommandMenu.count++;
        }
    }
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x20, ui_duel_slash, 4, 2);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x40, ui_duel_slash - 0x100, 4, 2);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x3800, ui_duel_command_icons, 26, 2);
}
