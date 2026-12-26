#!/bin/bash

LOCATION=$1
FORMAT=$2

curl wttr.in/${LOCATION}?${FORMAT}
