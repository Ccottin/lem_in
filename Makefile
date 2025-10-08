NAME	:= lem-in
CC		:= cc

SRC_DIR	:= src
OBJ_DIR	:= obj
# Modify this if ever you create a directory for header
HDR_DIR	:= src

CFLAGS	:= -Wall -Wextra -Werror -I./$(HDR_DIR) -MMD -MP #-g3 -fsanitize=address

SRC		:= $(wildcard $(SRC_DIR)/*.c) 
# Pattern substitution between income and outcome, then the source
OBJ		:= $(patsubst $(SRC_DIR)/%.c, $(OBJ_DIR)/%.o, $(SRC))


#'-..__..-*-..__..-*-.._..-*  Rules  *-..__..-*-..__..-*-..__..-'#
#
# rule [ also named target ] : [ prerequise 1 ]  [ prerequise 2 ] [ prerequise X ] 
#	[ what the rule is actually doing ]
# quick reminder : 
# $@ = target [so the rule's name]
# $< = first prerequise
# $^ = all prerequises


all	: $(NAME)

# Compilation -> one file at a time, prerequise per prerequise
$(OBJ_DIR)/%.o : $(SRC_DIR)/%.c
	@mkdir -p $(OBJ_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

# Linkage -> all files together, all prerequise together
$(NAME)	: $(OBJ)
		$(CC) $(CFLAG) $^ -o $@

clean :
		rm -rf $(OBJ_DIR)

fclean : clean
		rm -rf $(NAME)

re : fclean all

-include $(OBJ:.o=.d)

.PHONY : all clean fclean re