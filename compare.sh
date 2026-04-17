#!/bin/bash

set -e

hash='4'
tc='3+0.03'
base='main'
variant='fischerandom'
book='./books/dfrc-sp.fen'
loglevel='warn'
enginelog='false'
elo0='0'
elo1='4'
for arg in "$@"; do
    case "$arg" in
    hash=*)
        hash="${arg#hash=}"
        ;;
    tc=*)
        tc="${arg#tc=}"
        ;;
    base=*)
        base="${arg#base=}"
        ;;
    variant=*)
        variant="${arg#variant=}"
        ;;
    book=*)
        book="${arg#book=}"
        ;;
    loglevel=*)
        loglevel="${arg#loglevel=}"
        ;;
    enginelog=*)
        enginelog="${arg#enginelog=}"
        ;;
    elo0=*)
        elo0="${arg#elo0=}"
        ;;
    elo1=*)
        elo1="${arg#elo1=}"
        ;;
    esac
done


branch=$(git branch --show-current)

fastchess \
    -engine cmd="./branches/seawall-${branch}" name="seawall-${branch} #1" \
    -engine cmd="./branches/seawall-${base}" name="seawall-${base} #2" \
    -each option.Hash="$hash" tc="$tc" \
    -variant "${variant}" \
    -openings file="${book}" format=epd order=random \
    -rounds 1000000 -repeat \
    -concurrency 6 \
    -sprt elo0="${elo0}" elo1="${elo1}" alpha=0.05 beta=0.05 \
    -log file=compare.log level="${loglevel}" engine="${enginelog}" \
    -pgnout file="pgn/$(date '+%Y%m%d-%H%M%S').pgn"
