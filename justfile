set quiet

# The gate: every prek hook on all files
[group('quality')]
q-check:
    prek run --all-files
