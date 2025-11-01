/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_split.c                                         :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: jdel-cer <jdel-cer@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/10/02 17:40:58 by jdel-cer          #+#    #+#             */
/*   Updated: 2025/10/04 18:17:49 by jdel-cer         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include <string.h>
#include <stdlib.h>
#include <stdio.h>
#include "libft.h"

static int	ft_countwords_aux(char const *s, char c, int *len_act_idx)
{
	int	i;
	int	count;
	int	active;

	i = 0;
	count = 0;
	active = 0;
	len_act_idx[0] = 0;
	len_act_idx[1] = 0;
	len_act_idx[2] = 0;
	while (s[i])
	{
		if (s[i] != c && active == 0)
		{
			active = 1;
			count++;
		}
		else if (s[i] == c)
			active = 0;
		i++;
	}
	return (count);
}

static void	ft_free_doub_p(char **ptr)
{
	int	i;

	i = 0;
	if (!ptr)
		return ;
	while (ptr[i])
		free(ptr[i++]);
	free(ptr);
}

static int	ft_cpyword(char **p_src, int index, char *start, int len)
{
	p_src[index] = malloc(len + 1);
	if (!p_src[index])
		return (0);
	ft_memcpy(p_src[index], start, len);
	p_src[index][len] = '\0';
	return (1);
}

static void	ft_aux(int *len_act_idx, char const *s, char c, char *start)
{
	len_act_idx[1] = 0;
	if (*s == c)
		len_act_idx[0] = s - start;
	else
		len_act_idx[0] = s - start + 1;
}

/**
 * Allocate an array of strings, resulting from splitting the string 's' 
 * into substrings using the character 'c' as a delimiter.

 * @param s the string to be split.
 * @param c the delimiter character.
 * 
 * @return Pointer to a NULL-terminated array of strings, or NULL 
 * if allocation fails.
 */
char	**ft_split(char const *s, char c)
{
	int		len_act_idx[3];
	char	*start;
	char	**p_src;

	start = (char *)s;
	p_src = malloc((ft_countwords_aux(s, c, len_act_idx) + 1) * sizeof(char *));
	if (!p_src)
		return (NULL);
	while (*s)
	{
		if (*s != c && !len_act_idx[1])
		{
			len_act_idx[1] = 1;
			start = (char *)s;
		}
		else if ((*s == c || *(s + 1) == '\0') && len_act_idx[1])
		{
			ft_aux(len_act_idx, s, c, start);
			if (!ft_cpyword(p_src, len_act_idx[2]++, start, len_act_idx[0]))
				return (ft_free_doub_p(p_src), NULL);
		}
		s++;
	}
	p_src[len_act_idx[2]] = NULL;
	return (p_src);
}
/*
void print_doub_p(char **cadenas) {
    if (cadenas == NULL) {
        printf("El puntero es NULL.\n");
        return;
    }

    int i = 0;
    while (cadenas[i] != NULL) {
        printf("Cadena[%d]: %s\n", i, cadenas[i]);
        i++;
    }
	printf("================\n");
}

int main(void)
{
	char **splited = ft_split("hello!zzzzzzzz", 'z');
	char **splited2 = ft_split("....split.....this.for..me!...", '.');
	print_doub_p(splited);
	print_doub_p(splited2);
}
*/