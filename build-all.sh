#!/usr/bin/env bash

PKGS=(
	python-pytest
	python-screeninfo
	python-imageio
	python-imageio-ffmpeg
	python-fsspec

	fastfetch
	freeimage
	hyprlock
	hyprpicker
	hyprshot
	pxos
	uwufetch
	viu
	waypaper
	tetoservice
)

if [ ! -e out ]; then
	mkdir out
elif [ -d out -o -L out ]; then
	rm -rf out/*
else
	echo "Error: \"out\" exists and is not a directory"
	exit 1
fi

OUTPATH=$(realpath out)

for i in "${PKGS[@]}"; do
	pushd "$i"
	
	makepkg -si --nocheck || exit 1
	mv *.pkg.tar.zst "$OUTPATH"

	rm *.tar* *.zip
	rm -rf pkg src

	popd
done

pushd "$OUTPATH"
repo-add custom.db.tar.gz *.pkg.tar.zst
