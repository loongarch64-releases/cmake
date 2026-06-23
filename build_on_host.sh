#!/bin/bash

set -ex;

org='Kitware'
proj='CMake'

version=$1

docker_build() {
    if [[ -z ${version} ]]; then
        version=$(./versions.sh 1)
    fi
    declare -l builder
    builder="${org}-${proj}-builder"
    local version=${version#v}
    docker build -t ${builder} .
    docker run --rm -v$(pwd):/workspace -e CMAKE_VERSION=${version} ${builder}
    docker rmi ${builder}
}

docker_build
