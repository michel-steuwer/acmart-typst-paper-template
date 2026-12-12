# Build the paper with Typst (see README.md).
#
#   make               the draft, with line numbers             -> main.pdf
#   make watch         the draft, rebuilt whenever a file changes
#   make submission    anonymous, with line numbers             -> main-submission.pdf
#   make camera-ready  the final version                        -> main-camera-ready.pdf
#   make sample        the sample paper showing the features    -> sample.pdf
#   make clean         remove the PDFs

TYPST ?= typst
# Only the fonts in fonts/, so that the PDF is the same on every computer
FLAGS = --font-path fonts --ignore-system-fonts

.PHONY: draft watch submission camera-ready sample clean

draft:
	$(TYPST) compile $(FLAGS) --input mode=draft main.typ main.pdf

watch:
	$(TYPST) watch $(FLAGS) --input mode=draft main.typ main.pdf

submission:
	$(TYPST) compile $(FLAGS) --input mode=submission main.typ main-submission.pdf

camera-ready:
	$(TYPST) compile $(FLAGS) --input mode=camera-ready main.typ main-camera-ready.pdf

sample:
	$(TYPST) compile $(FLAGS) sample.typ sample.pdf

clean:
	rm -f main.pdf main-submission.pdf main-camera-ready.pdf sample.pdf
