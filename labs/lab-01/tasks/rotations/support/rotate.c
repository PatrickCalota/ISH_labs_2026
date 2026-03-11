#include <stdio.h>

#include "rotate.h"
void rotate_left(unsigned int *number, int bits)
{
	unsigned int a = *number; bits %= 32;
	unsigned int ls = a >> (32 - bits);
        unsigned int rs = a & ((1 << (32 - bits)) - 1);
        *number = (rs << bits) + ls;
}

void rotate_right(unsigned int *number, int bits)
{
	unsigned int a = *number;
	unsigned int ls = a >> bits;
	unsigned int rs = a & ((1 << bits) - 1);
	*number = (rs << (32 - bits)) + ls;
}
