#!/bin/sh
# Create a new tmux session with a bunch of windows.
SESSIONNAME='dev'
LABDIR="$HOME"/lab
CODEDIR="$LABDIR"/code/

tmux new-session -d -s $SESSIONNAME -n home
tmux new-window -t $SESSIONNAME -n lab -c "$LABDIR"
tmux new-window -t $SESSIONNAME -n code -c "$CODEDIR"
tmux attach -t $SESSIONNAME
