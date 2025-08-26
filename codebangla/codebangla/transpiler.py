# -*- coding: utf-8 -*- 

"""Core transpiler logic for converting Bangla-Python to Python."""

import tokenize
import io

from .mappings import KEYWORD_MAP
from .utils import convert_bangla_numerals

def transpile(code):
    """Transpiles a string of Bangla-Python code to standard Python using token coordinates."""
    tokens = tokenize.generate_tokens(io.StringIO(code).readline)
    
    result_parts = []
    last_line = 0
    last_col = 0

    for token in tokens:
        start_line, start_col = token.start
        end_line, end_col = token.end

        if start_line > last_line:
            result_parts.append('\n' * (start_line - last_line))
            last_col = 0
        if start_col > last_col:
            result_parts.append(' ' * (start_col - last_col))

        token_string = token.string
        if token.type == tokenize.NAME:
            string_to_append = KEYWORD_MAP.get(token_string, token_string)
        elif token.type == tokenize.NUMBER:
            string_to_append = convert_bangla_numerals(token_string)
        elif token.type in (tokenize.ENCODING, tokenize.NL, tokenize.NEWLINE, tokenize.ENDMARKER):
            string_to_append = ''
        else:
            string_to_append = token_string
        
        result_parts.append(string_to_append)
        
        last_line = end_line
        last_col = end_col
        
    return "".join(result_parts)
