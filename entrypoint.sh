#!/bin/bash

# プロジェクトがなければ作成
if [ ! -f "Study.csproj" ]; then
    echo "プロジェクトを作成中..."
    dotnet new console
    echo "プロジェクト作成完了！"
fi

# コンテナを起動し続ける
exec "$@"