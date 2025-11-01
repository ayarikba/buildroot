#!/bin/bash

BUILDROOT_PATH="buildroot"
BUILDROOT_REPO="https://gitlab.com/buildroot.org/buildroot.git"
BUILDROOT_BRANCH="2025.08.x"

if [ ! -d "$BUILDROOT_PATH" ]; then
    git clone "$BUILDROOT_REPO"   "$BUILDROOT_PATH"
else
    echo "Buildroot directory already exists."
fi

cd "$BUILDROOT_PATH" || {
    echo "Buildroot installation failed check the file  $BUILDROOT_PATH"  
    exit 1
    }

branches=$(git branch -a | grep -F  "$BUILDROOT_BRANCH" || true)
if [ -z "$branches" ]; then
    echo "Branch $BUILDROOT_BRANCH not found"
else
    git switch "$BUILDROOT_BRANCH"
fi


## curl -O https://buildroot.org/downloads/Vagrantfile; vagrant up


make menuconfig