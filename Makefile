PANDOC := pandoc

LECTURE_DIR := lec
SLIDES_DIR  := slides
HEADER      := config/header.tex

MD_FILES  := $(wildcard $(LECTURE_DIR)/lec*.md)
PDF_FILES := $(patsubst $(LECTURE_DIR)/%.md,$(SLIDES_DIR)/%.pdf,$(MD_FILES))

PANDOC_FLAGS := \
	-t beamer \
	-V aspectratio=169 \
	--include-in-header=$(HEADER)

.PHONY: all clean

all: $(PDF_FILES)

$(SLIDES_DIR)/%.pdf: $(LECTURE_DIR)/%.md $(HEADER) | $(SLIDES_DIR)
	$(PANDOC) $(PANDOC_FLAGS) $< -o $@

$(SLIDES_DIR):
	mkdir -p $@

clean:
	rm -f $(SLIDES_DIR)/*.pdf
