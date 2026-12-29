#include "global.h"
#include "game/calendar.h"
#include "audio_ids.h"
#include "structs/SaveData.h"

extern const u16 sound_music_index[MUSIC_COUNT + 2];
void StopMusic(void);
void PlayMusic(enum Music music);
void PlaySongFadingIn(u32 music, u32 speed);

struct MusicArgs
{
    u16 music:8;
    u16 fade:6; /* the speed */
    u16 fade_in:1;
    u16 again:1;
};

/* plays a song; 0 stops it, 1 stands for the day's own */
s32 EventPlayMusic(const u16 *args) {
    u32 word = args[0];
    u32 again = (u16)word >> 15;
    u32 fade_in = (word << 16) >> 30 & 1;
    u32 fade = FIELD(word, 8, 6);
    u32 index = word & 255;
    u32 music;

    switch (index) {
        case 0:
            StopMusic();
            break;
        case 1: {
            u32 day = WEEKDAY(SaveData.today);

            if (day == 6 || day == 0) music = 0;
            else music = 1;
            break;
        }
        default:
            music = sound_music_index[index];
            break;
    }
    if (index != 0) {
        if (fade_in == 1) PlaySongFadingIn(music, fade);
        else if (again == 1) PlayMusic(music);
        else PlayMusic(music);
    }
    return 1;
}
