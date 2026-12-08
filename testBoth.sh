#!/usr/bin/env bash

tmux new-session -d -s test_session "dotnet run --project src/Server/Server.csproj; bash"
tmux split-window -h "dotnet run --project src/Client/Client.csproj; bash"
tmux attach-session -t test_session
