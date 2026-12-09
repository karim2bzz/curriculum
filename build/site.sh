#!/bin/sh
# Picks which language this Vercel project publishes.
# The original "curriculum" project is the French site; any other project is English.
set -e
FR_PROJECT_ID="prj_PTUrWvRPW9fHlimLKJJhA0VO8qVe"
if [ "${VERCEL_PROJECT_ID:-$FR_PROJECT_ID}" = "$FR_PROJECT_ID" ]; then
  echo "Building FR site"; sh build/fr.sh
else
  echo "Building EN site"; sh build/en.sh
fi
