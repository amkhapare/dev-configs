session_exists ()
{
    ! tmux has-session -t "=$1" 2>/dev/null
}
