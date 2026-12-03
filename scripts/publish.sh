#!/bin/sh
# Pushes the current branch as the repo owner's personal account, regardless of the active gh login
# or any credential the host app injects for github.com.
set -e

owner=Gopikrishna19

git \
  -c credential.https://github.com.helper= \
  -c "credential.https://github.com.helper=!f() { echo username=$owner; echo password=\$(env -u GH_TOKEN -u GITHUB_TOKEN gh auth token --user $owner); }; f" \
  push "$@"
