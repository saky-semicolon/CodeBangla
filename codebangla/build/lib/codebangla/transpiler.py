# -*- coding: utf-8 -*-

"""Core transpiler logic for converting Bangla-Python to Python."""

import tokenize
import io
from tokenize import untokenize

from .mappings import KEYWORD_MAP
from .utils import convert_bangla_numerals

def transpile(code):
    """Transpiles a string of Bangla-Python code to standard Python."""
    tokens = tokenize.generate_tokens(io.StringIO(code).readline)
    new_tokens = []

    for token in tokens:
        if token.type == tokenize.NAME:
            # If the token is a name, check if it's a Bangla keyword
            new_string = KEYWORD_MAP.get(token.string, token.string)
            new_tokens.append((tokenize.NAME, new_string))
        elif token.type == tokenize.NUMBER:
            # If the token is a number, convert Bangla numerals
            new_tokens.append((tokenize.NUMBER, convert_bangla_numerals(token.string)))
        else:
            # For all other tokens, keep them as is
            new_tokens.append((token.type, token.string))

    return untokenize(new_tokens)
