#!/bin/sh
set -eu
sudo apt update
sudo apt install build-essential cmake gdb pkgconf dpkg zip unzip python3 python3-pyside6.qtwidgets python3-pyside6.qtgui python3-pyside6.qtcore python3-pyside6.qtwebenginewidgets python3-cryptography python3-docx python3-openpyxl python3-lxml python3-pil python3-xlsxwriter python3-typing-extensions python3-reportlab python3-pypdf poppler-utils alsa-utils espeak-ng python3-pyaudio mbrola mbrola-de4 mbrola-en1
python3 lunagpt/main.py
