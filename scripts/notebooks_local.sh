#!/usr/bin/env bash
micromamba activate dna 2>/dev/null || conda activate dna
jupyter notebook notebooks/
