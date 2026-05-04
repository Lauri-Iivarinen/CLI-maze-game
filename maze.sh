curr_x=0
curr_y=1
maze_str=("##########" "S........#" "########.#" "####.....#" "####.#####" "####G#####")
step_ok=0
completed=0
maze_str_hard=("#S##############################" "#.#################.############" "#....#######..................##" "####.####....###.######.#####.##" "#....##...######.######.#####.##" "#.####..#####.#########....##.##" "#......###.##.......######.##.##" "########......#####.######.##.##" "#############.##.##........##.##" "###.....#####.##.############.##" "###.###.......##..............##" "###.#####################.######" "###.................#####....###" "###################.########.###" "###################G############")

if [[ "$1" = "-h" ]] ; then echo "WASD to move, x to close game. Use './maze.sh hard' for harder maze" && exit 0 ; fi

draw_maze() {
    y=0
    for row in ${maze_str[@]}
    do
        if [[ $y = $curr_y ]]
        then echo $row | sed s/./X/$(($curr_x+1))
        else echo $row
        fi
        y=$(($y+1))
    done
}

check_step() {
    _x=$(($1))
    _y=$(($2))
    y=0
    row=${maze_str[$_y]}
    
    if [[ "${row:$_x:1}" = "." ]]
    then step_ok=1
    elif [[ "${row:$_x:1}" = "G" ]]
    then step_ok=1 && completed=1
    fi
}

if [[ "$1" = "hard" ]] ; then maze_str=(${maze_str_hard[@]}) && curr_x=1 && curr_y=0 ; fi

while [[ "$i" != "x" ]]
do
    clear
    echo ""
    draw_maze
    if [[ $completed = 1 ]] ; then echo "" && echo "GAME CLEARED" && exit 0 ; fi
    read -rn 1 i

    next_x=$(($curr_x))
    next_y=$(($curr_y))

    if [[ "$i" = "w" ]]
    then next_y=$(($curr_y-1))
    elif [[ "$i" = "s" ]]
    then next_y=$(($curr_y+1))
    elif [[ "$i" = "a" ]]
    then next_x=$(($curr_x-1))
    elif [[ "$i" = "d" ]]
    then next_x=$(($curr_x+1))
    fi
    
    step_ok=0
    check_step $next_x $next_y
    if [[ $step_ok = 1 ]]
    then curr_x=$(($next_x)) && curr_y=$(($next_y))
    fi
done

echo ""
echo "CANCELLED"