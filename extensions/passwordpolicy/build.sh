#!/bin/bash

make clean && make USE_PGXS=1 && make USE_PGXS=1 install && make installcheck