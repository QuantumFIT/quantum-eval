#!/bin/bash

COMBINED_FILE="../bench/sim/no-measure_SL-all.input"

# empty
> "$COMBINED_FILE"

INPUT_FILES=("../bench/sim/no-measure_BernsteinVazirani.input" "../bench/sim/no-measure_Feynman.input" "../bench/sim/no-measure_MCToffoli.input" "../bench/sim/no-measure_ModifiedRevLib.input" "../bench/sim/no-measure_MOGrover.input" "../bench/sim/no-measure_Random.input" "../bench/sim/no-measure_RevLib.input")

for f in "${INPUT_FILES[@]}"; do
    cat "$f" >> "$COMBINED_FILE"
done

# remove duplicate lines
sort -u "$COMBINED_FILE" -o "$COMBINED_FILE"

echo "Combined ${#INPUT_FILES[@]} files into $COMBINED_FILE"
