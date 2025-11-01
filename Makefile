# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: jdel-cer <jdel-cer@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/09/29 23:18:02 by jdel-cer          #+#    #+#              #
#    Updated: 2025/10/03 23:23:56 by jdel-cer         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

# Nombre del programa
NAME = libft.a

# Complilador
CC = cc

# Flags
CFLAGS = -Wall -Wextra -Werror

# Archivos
SRCS = ft_atoi.c \
	ft_bzero.c \
	ft_calloc.c \
	ft_isalnum.c \
	ft_isalpha.c \
	ft_isascii.c \
	ft_isdigit.c \
	ft_isprint.c \
	ft_itoa.c \
	ft_memchr.c \
	ft_memcmp.c \
	ft_memcpy.c \
	ft_memmove.c \
	ft_memset.c \
	ft_putchar_fd.c \
	ft_putendl_fd.c \
	ft_putnbr_fd.c \
	ft_putstr_fd.c \
	ft_split.c \
	ft_strchr.c \
	ft_strdup.c \
	ft_striteri.c \
	ft_strjoin.c \
	ft_strlcat.c \
	ft_strlcpy.c \
	ft_strlen.c \
	ft_strmapi.c \
	ft_strncmp.c \
	ft_strncmp.c \
	ft_strnstr.c \
	ft_strrchr.c \
	ft_strtrim.c \
	ft_substr.c \
	ft_tolower.c \
	ft_toupper.c

# Objetos
OBJS = $(SRCS:.c=.o)

# Archivos bonus
BONUS = ft_lstnew_bonus.c \
	ft_lstadd_front_bonus.c \
	ft_lstsize_bonus.c \
	ft_lstlast_bonus.c \
	ft_lstadd_back_bonus.c \
	ft_lstdelone_bonus.c \
	ft_lstclear_bonus.c \
	ft_lstiter_bonus.c \
	ft_lstmap_bonus.c

# Objetos bonus
BONUS_OBJ = $(BONUS:.c=.o)

# Variable de eliminacion forzada
RM = rm -f

# Comando por defecto
all: $(NAME)

$(NAME): $(OBJS)
	ar rcs $(NAME) $(OBJS)

# Comando para bonus
bonus: $(OBJS) $(BONUS_OBJ)
	ar rcs $(NAME) $(OBJS) $(BONUS_OBJ)

clean:
	$(RM) $(OBJS) $(BONUS_OBJ)

fclean: clean
	$(RM) $(NAME)

re: fclean all

.PHONY: all clean fclean re






















































# NAME = libft.a
# 
# CC = gcc //compildor
# CCFLAGS = -Wall -Wextra -Werror //flags
# RM = rm -rf //borrar
# 
# 
# MY_SOURCES =ft_isdigit.c\

# 
# OBJS = $(MY_SOURCES:.c=.o) // una variable cuya dependencia es convertir los . c en .o
# 
# $(NAME) : $(OBJS)
# 	@ar crs $(NAME) $(OBJS) //crear el ejecutable
# 
# all: $(NAME)
# 
# %.o : %.c
# 	@$(CC) $(CCFLAGS) -c -o $@ $< //indicadores
# clean:
# 	@$(RM) $(OBJS)
# fclean: clean
# 	@rm -f $(NAME)
# re: fclean all //limpiar y recompilar todo
# .PHONY: all clean fclean re