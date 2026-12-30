#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "sheets.h"
#include "structs/BanlistEntry.h"
#include "structs/LayerManager.h"
#include "structs/PdaDuelistsScreen.h"
#include "structs/PdaScreen.h"
#include "structs/SaveData.h"

extern struct LayerManager MailSpeakerLayers;
extern const u8 scene_pda_call_dialog_element[], ui_bg_tiles_grass_pal[], ui_bg_tiles_grass[],
    ui_pda_mail_icon_pal[], ui_system_debug_font_pal[];
void GetPdaMail(u16 mail, u16 *character, u16 *expression, u16 *number, u16 *room);
void UpdateHeadChecksum(void);
void InitLayers(struct LayerManager *manager, u32 count, u32 flags);
void InitLayer(u32 layer, u32 first_tile, u32 first_color);
u16 LoadLayer(u32 layer, u16 character, u16 expression, u32 set, char *text);
void PlaceMailSpeaker(void);
u16 GetTextColor(u32 number, u32 dark);
void LoadLocationBackground(u32 location, u32 period);
void CardPileBackgroundLoad(void *map, u32 bank, u32 tile, u32 x, u32 y, const void *scene);
void DrawBioPattern(u32 frame);
void DrawDuelistReply(u32 mail, u16 character, u16 number);

/* tells of the next ban list, which holds from now on */
#define BANLIST_MAIL 3

/* one step per call; 1 once the mail is on the screen. The mail itself may name another character, number and room */
s32 OpenNewMail(u16 mail, u16 character, u16 number, u16 room) {
    u16 expression = 1;

    GetPdaMail(mail, &character, &expression, &number, &room);
    switch (PdaScreen.substep) {
        case 0:
            FastClearMemory(&PdaDuelistsScreen, sizeof(PdaDuelistsScreen));
            if (mail == BANLIST_MAIL) {
                SaveData.banlist = ++SaveData.banlist % (u32)BANLIST_COUNT;
                UpdateHeadChecksum();
            }
            InitLayers(&MailSpeakerLayers, 1, 0);
            InitLayer(0, 0, 16);
            while (!LoadLayer(0, character, expression, 0, NULL));
            PlaceMailSpeaker();
            LOAD_PALETTES(OBJ_PALETTE(0), ui_system_debug_font_pal, 1);
            *OBJ_COLOR(1) = GetTextColor(1, 0);
            *OBJ_COLOR(2) = GetTextColor(6, 0);
            *OBJ_COLOR(3) = GetTextColor(8, 0);
            *OBJ_COLOR(8) = 0;
            PdaScreen.substep++;
            break;
        case 1:
            REG_DISPCNT &= ~DISPCNT_BG1;
            LoadLocationBackground(room, 0);
            PdaScreen.substep++;
            break;
        case 2:
            FastClearMemory(BG_MAP(2), 0x800);
            CardPileBackgroundLoad(BG_MAP(2), 1, 79, 9, 0x263, scene_pda_call_dialog_element);
            LOAD_PALETTES(BG_PALETTE(10), ui_bg_tiles_grass_pal, 1);
            LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 0x25B), ui_bg_tiles_grass, 8 * 32);
            DrawBioPattern(0);
            LOAD_PALETTES(OBJ_PALETTE(10), ui_pda_mail_icon_pal, 1);
            LOAD_SHEET(OBJ_TILE_ADDRESS(844), ui_pda_mail_icon);
            REG_BLDCNT = BLDCNT_BUILD(BLDCNT_BG1, BLDCNT_BG2 | BLDCNT_BG3 | BLDCNT_OBJ, 1);
            REG_BLDALPHA = BLDALPHA_BUILD(6, 10);
            PdaScreen.substep++;
            break;
        case 3:
            DrawDuelistReply(mail, character, number);
            REG_WIN0H = WINDOW_RANGE(120, 240);
            REG_WIN0V = WINDOW_RANGE(0, 160);
            REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
            REG_WININ = WINCNT_BG0 | WINCNT_BG1 | WINCNT_BG2 | WINCNT_BG3 | WINCNT_BLD;
            REG_DISPCNT |= DISPCNT_WIN0;
            PdaScreen.substep = 0;
            return 1;
    }
    return 0;
}
