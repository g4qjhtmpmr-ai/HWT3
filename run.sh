#!/bin/bash

CMD=$1
DIR=$(pwd)

case $CMD in
    build_generator)
        docker build -t hw3-generator ./generator
        ;;
    run_generator)
        mkdir -p data
        docker run --rm -v "$DIR/data:/data" hw3-generator
        ;;
    create_local_data)
        mkdir -p local_data
        python3 generator/generate.py "$DIR/local_data"
        ;;
    build_reporter)
        docker build -t hw3-reporter ./reporter
        ;;
    run_reporter)
        mkdir -p data
        docker run --rm -v "$DIR/data:/data" hw3-reporter
        ;;
    structure)
        find . -not -path '*/\.*' | sort | awk '
        BEGIN {FS="/"; OFS="├── "}
        {
            for(i=2;i<NF;i++) printf "│   ";
            if(NF>1) printf OFS;
            print $NF
        }'
        ;;
    clear_data)
        rm -f data/*.csv data/*.html
        ;;
    inside_generator)
        docker run --rm -v "$DIR/data:/data" hw3-generator ls -la /data
        ;;
    inside_reporter)
        docker run --rm -v "$DIR/data:/data" hw3-reporter ls -la /data
        ;;
esac