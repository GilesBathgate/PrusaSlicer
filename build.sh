#!/bin/bash

sudo apt -y install cmake g++ libboost-dev libboost-filesystem-dev libboost-log-dev libboost-locale-dev libboost-iostreams-dev libboost-nowide-dev libeigen3-dev libtbb-dev libcurl4-gnutls-dev libcereal-dev libnlopt-dev libhidapi-dev libqhull-dev nlohmann-json3-dev libbgcode-dev libheatshrink-dev libz3-dev libnanosvg-dev libfmt-dev libsdl2-dev libexpected-dev libspdlog-dev liblua5.4-dev libcli11-dev libpugixml-dev libpaho-mqtt-dev libpaho-mqttpp-dev libyaml-cpp-dev libmagicenum-dev

LIBRARY_PREFIX=/home/giles/local/usr
INSTALL_PREFIX=/home/giles/projects/prusa

cmake -S deps -B deps/build
cmake --build deps/build --target dep_matdb dep_prusa_fdm_mixer dep_Sol2 dep_yoga dep_Tracy dep_LibAssert dep_GLEW

rm -r build
mkdir build
cmake -S . -B build \
         -DCMAKE_PREFIX_PATH="$PWD/deps/build/destdir/usr/local" \
         -DSLIC3R_YAML=yaml-cpp \
         -DSLIC3R_STATIC=1 \
         -DSLIC3R_GTK=3 \
         -DSLIC3R_PCH=OFF \
         -DSLIC3R_ENABLE_FORMAT_STEP=0 \
         -DwxWidgets_CONFIG_EXECUTABLE=${LIBRARY_PREFIX}/bin/wx-config \
         -DSLIC3R_BUILD_TESTS=OFF \
         -DCMAKE_BUILD_TYPE=RelWithDebInfo \
         -DCMAKE_INSTALL_PREFIX=${INSTALL_PREFIX} \
         -DCMAKE_INSTALL_RPATH=${LIBRARY_PREFIX}/lib \
         -DCMAKE_INSTALL_RPATH_USE_LINK_PATH=ON
cmake --build build --parallel $(nproc)
cmake --build build --target install
