# -*- coding: utf-8 -*-

"""Utility functions for CodeBangla."""

from .mappings import BANGLA_TO_ENGLISH_NUMERALS

def convert_bangla_numerals(token_string):
    """Converts any Bangla numerals in a string to English numerals."""
    return "".join(BANGLA_TO_ENGLISH_NUMERALS.get(char, char) for char in token_string)
