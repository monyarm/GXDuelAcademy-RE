#include "global.h"
#include "structs/TileMovie.h"
#include "game/tile_movie.h"

/* DrawTileMovie with every piece at the same point */
void DrawTileMovieAtPoint(s16 x, u16 y, struct TileMovie *movie, u16 advance) {
    const u16 *position = movie->position;
    s32 i;

    if (movie->frame >= movie->frame_count) {
        StartTileMovie(movie);
        return;
    }
    REG_DISPCNT |= DISPCNT_OBJ_1D;
    movie->piece_count = ReadHalfword(&position);
    for (i = 0; i < movie->piece_count; i++) {
        u16 picture = ReadHalfword(&position);
        s16 left = 0;
        s16 top = 0;

        ReadHalfword(&position);
        ReadHalfword(&position);
        OAM_OBJECT(i).is_8bpp = 0;
        OAM_OBJECT(i).x = left + x;
        OAM_OBJECT(i).y = top + y;
        SHOW_MOVIE_PICTURE(i, movie, picture);
        OAM_OBJECT(i).shape = 0;
        SET_MOVIE_PICTURE_SIZE(i, movie, picture);
    }
    if (advance) {
        movie->position = position;
        movie->frame++;
    }
}
