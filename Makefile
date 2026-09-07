PANDOC := pandoc

LECTURE_DIR := lec
SLIDES_DIR  := slides
CONFIG_DIR  := config
KMBEAMER_DIR := $(CONFIG_DIR)/kmbeamer
HEADER := $(CONFIG_DIR)/header.tex

MD_FILES  := $(wildcard $(LECTURE_DIR)/lec*.md)
PDF_FILES := $(patsubst $(LECTURE_DIR)/%.md,$(SLIDES_DIR)/csed101-%.pdf,$(MD_FILES))

PANDOC_FLAGS := \
	-t beamer \
	-V aspectratio=169 \
	--metadata-file=$(CONFIG_DIR)/metadata.yaml \
	--include-in-header=$(HEADER)

.PHONY: all clean

all: $(PDF_FILES)

$(SLIDES_DIR)/csed101-%.pdf: $(LECTURE_DIR)/%.md $(HEADER) | $(SLIDES_DIR)
	TEXINPUTS=$(KMBEAMER_DIR):$$TEXINPUTS \
	$(PANDOC) $(PANDOC_FLAGS) $< -o $@

$(SLIDES_DIR):
	mkdir -p $@

clean:
	rm -f $(SLIDES_DIR)/*.pdf
