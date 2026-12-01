STAGE0 ?= ../bcc
SRC := src/bbc.b
BUILD := build
STAGE1 := $(BUILD)/stage1/bbc
STAGE2 := $(BUILD)/stage2/bbc
STAGE3 := $(BUILD)/stage3/bbc

.SUFFIXES:
.PHONY: all stage1 stage2 stage3 test clean

all: stage3

stage1: $(STAGE1)

$(STAGE1): $(SRC) $(STAGE0) ../lib/libb.c ../lib/libb.h ../lib/btarget.h ../lib/binit.h ../lib/bcall.h ../lib/bargs.h ../lib/bunix.h ../lib/bformat.h ../lib/bprimitives.h ../lib/bpaths.h
	mkdir -p $(BUILD)/stage1
	$(STAGE0) $(SRC) -o $(STAGE1)

stage2: $(STAGE2)

$(STAGE2): $(STAGE1) $(SRC)
	mkdir -p $(BUILD)/stage2
	$(STAGE1) $(SRC) -o $(STAGE2)

stage3: $(STAGE3)

$(STAGE3): $(STAGE2) $(SRC)
	mkdir -p $(BUILD)/stage3
	$(STAGE2) $(SRC) -o $(STAGE3)

BOOTSTRAP_SUITES := intr_runtime \
	output_errors \
	switch_runtime \
	tty_runtime \
	external_scope \
	putchar_runtime \
	vector_extent \
	seek_runtime \
	char_storage \
	argv_runtime \
	global_storage \
	declarations \
	unix_metadata \
	number_formatting \
	open_runtime \
	read_runtime \
	docs_examples \
	mkdir_runtime \
	label_cells \
	library_names \
	allocation_sizes \
	function_cells \
	parameter_layout \
	word_arithmetic \
	reread_runtime \
	call_frames \
	library_bindings \
	identifier_bytes
BOOTSTRAP_TESTS := test-run test-conformance test-limits test-input-errors
BOOTSTRAP_TESTS += $(foreach stage,1 2 3,$(addprefix test-stage$(stage)-,expression_differential $(BOOTSTRAP_SUITES)))

.PHONY: $(BOOTSTRAP_TESTS)
test: $(BOOTSTRAP_TESTS)

$(BOOTSTRAP_TESTS): stage3

test-run:
	bash tests/run.sh

test-conformance:
	python3 tests/conformance.py

test-limits:
	python3 tests/limits.py

test-input-errors:
	python3 tests/input_errors.py

define stage_tests
test-stage$(1)-expression_differential:
	python3 ../tests/test_expression_differential.py --backend bootstrap --compiler $(BUILD)/stage$(1)/bbc

$(addprefix test-stage$(1)-,$(BOOTSTRAP_SUITES)): test-stage$(1)-%:
	python3 ../tests/test_$$*.py --bootstrap --compiler $(BUILD)/stage$(1)/bbc
endef
$(foreach stage,1 2 3,$(eval $(call stage_tests,$(stage))))

clean:
	rm -rf $(BUILD)
	rm -f src/*.b.c
