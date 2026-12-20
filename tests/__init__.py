"""Run from the checkout with python3 -m unittest discover -v."""

if not __debug__:
    raise RuntimeError("Run the test suite without -O or PYTHONOPTIMIZE")
