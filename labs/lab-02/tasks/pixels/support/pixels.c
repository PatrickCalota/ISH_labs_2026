// SPDX-License-Identifier: BSD-3-Clause

#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <assert.h>
#include <time.h>

#include "pixel.h"
#include "pixels.h"

#define GET_PIXEL(a, i ,j) (*(*((a) + (i)) + (j)))

void reverse_pic(struct picture *pic)
{
    int h = pic->height;
    struct pixel **table = pic->pix_array;
    for (int i = 0, j = h - 1; i < j; i++, j--) {
        struct pixel *tmp_row = *(table + i);
	*(table + i) = *(table + j);
	*(table + j)  = tmp_row;
    }
}

void color_to_gray(struct picture *pic)
{
    int h = pic->height, w = pic->width;
    struct pixel **table = pic->pix_array;
    for (int i = 0; i < h; i++) {
        for (int j = 0; j < w; j++) {
            GET_PIXEL(table, i, j).R *= 0.3;
	    GET_PIXEL(table, i, j).G *= 0.59;
	    GET_PIXEL(table, i, j).B *= 0.11;
	}
    }
}
