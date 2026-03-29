// SPDX-License-Identifier: BSD-3-Clause

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "len_xor.h"

int my_strlen(const char *str)
{
	char *p = (char *)str;
	while (*p != '\0') p++;
	return p - str;
}

void equality_check(const char *str)
{
	int len = my_strlen(str);
	///printf("length = %d\n", len);
        for (int i = 0, pwr = 1; i < len; i++, pwr = pwr * 2 % len) {
	    int jump = (i + pwr) % len;
            char a = *(str + i), b = *(str + jump);
            if (!(a - b)) printf("Address of %c: %p\n", a, str + i);  
	}
}
