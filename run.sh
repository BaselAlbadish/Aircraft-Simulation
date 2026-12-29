#!/bin/sh
# Linux
set -e
cd "$(dirname "$0")"
mkdir -p out
javac -nowarn -encoding UTF-8 -cp "lib/jars/*:lib/nifty/*" -d out $(find src -name '*.java')
exec java -Djava.library.path=lib/native -cp "out:lib/jars/*:lib/nifty/*:lib/nifty/dependencies/*" com.company.Main
