// SPDX-License-Identifier: BSD-3-Clause

#include <stdio.h>

#include "iterate.h"
#include "array.h"

void print_chars(void)
{
       char *char_ptr = (char *)&v;
       for (int i = 0; i < sizeof(v); i++) {
          printf("%p -> 0x%hhx\n", char_ptr, *char_ptr);
          char_ptr++;
       }
       printf("-------------------------------\n");
}

void print_shorts(void)
{
	short *short_ptr = (short *)&v;
	for (int i = 0; i < sizeof(v); i += 2) {
	   printf("%p -> 0x%hx\n", short_ptr, *short_ptr);
	   short_ptr++;
	}
	printf("-------------------------------\n");
}

void print_ints(void)
{
	int *int_ptr = (int *)&v;
	for (int i = 0; i < sizeof(v); i += 4) {
	   printf("%p -> 0x%x\n", int_ptr, *int_ptr);
	   int_ptr++;
	}
	printf("-------------------------------\n");
}

void print_long_longs(void)
{
	long long *ll_ptr = (long long*)&v;
	for (int i = 0; i < sizeof(v); i += 8) {
	   printf("%p -> 0x%lx\n", ll_ptr, *ll_ptr);
	   ll_ptr++;
	}
	printf("-------------------------------\n");
}
