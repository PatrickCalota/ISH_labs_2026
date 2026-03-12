// SPDX-License-Identifier: BSD-3-Clause

#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#include "delete_first.h"

char *delete_first(char *s, char *pattern)
{
     int siz_s = (int) strlen(s);
     int siz_p = (int) strlen(pattern);
     int i = 0;
     while (i < siz_s - siz_p + 1 && strncmp(s + i, pattern, siz_p)) 
	i++;
     if (i == siz_s - siz_p + 1) return s;
     for (int j = i; j < siz_s - siz_p; j++) s[j] = s[j + siz_p];
     s[siz_s - siz_p] = '\0';
     return s;
}
