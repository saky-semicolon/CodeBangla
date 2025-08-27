# CodeBangla Language Reference

This comprehensive reference covers all aspects of the CodeBangla programming language.

## Table of Contents

1. [Core Language Concepts](#core-language-concepts)
2. [Keyword Reference](#keyword-reference)
3. [Data Types](#data-types)
4. [Control Flow](#control-flow)
5. [Functions and Classes](#functions-and-classes)
6. [Error Handling](#error-handling)
7. [Modern Python Features](#modern-python-features)
8. [Best Practices](#best-practices)

## Core Language Concepts

### File Extension
CodeBangla files use the `.bp` extension (short for BanglaPython):
```
myprogram.bp
utils.bp
main.bp
```

### Character Encoding
All CodeBangla files should use UTF-8 encoding to properly handle Bangla text:
```python
# -*- coding: utf-8 -*-
```

### Comments
Comments work exactly like Python:
```python
# This is a single-line comment

"""
This is a multi-line comment
or docstring in Bangla
"""
```

### Mixed Language Support
You can mix Bangla and English keywords in the same file:
```python
# Mixed usage is supported
def english_function():
    chhap("This mixes English and Bangla")
    return sotti

shuru bangla_function():
    print("This also works")
    phiredao True
```

## Keyword Reference

### Basic I/O

| Bangla | Python | Example |
|--------|--------|---------|
| `chhap` | `print` | `chhap("Hello World")` |
| `neoa` | `input` | `naam = neoa("Your name: ")` |

### Variables and Constants

| Bangla | Python | Example |
|--------|--------|---------|
| `sotti` | `True` | `is_valid = sotti` |
| `miththa` | `False` | `is_error = miththa` |
| `shunno` | `None` | `result = shunno` |

### Control Flow

| Bangla | Python | Example |
|--------|--------|---------|
| `jodi` | `if` | `jodi x > 0:` |
| `noile_jodi` | `elif` | `noile_jodi x == 0:` |
| `noile` | `else` | `noile:` |
| `jotokkhon` | `while` | `jotokkhon x > 0:` |
| `er_jonno` | `for` | `er_jonno item moddhe items:` |
| `moddhe` | `in` | `jodi "key" moddhe dictionary:` |
| `thamo` | `break` | `thamo` |
| `chaliye_jao` | `continue` | `chaliye_jao` |

### Functions and Classes

| Bangla | Python | Example |
|--------|--------|---------|
| `shuru` | `def` | `shuru my_function():` |
| `classh` | `class` | `classh MyClass:` |
| `phiredao` | `return` | `phiredao result` |
| `tolotupi` | `yield` | `tolotupi value` |
| `tolotupi_theke` | `yield from` | `tolotupi_theke other_generator()` |

### Logical Operators

| Bangla | Python | Example |
|--------|--------|---------|
| `ebong` | `and` | `jodi a ebong b:` |
| `othoba` | `or` | `jodi a othoba b:` |
| `na` | `not` | `jodi na condition:` |

### Import System

| Bangla | Python | Example |
|--------|--------|---------|
| `ano` | `import` | `ano math` |
| `theke` | `from` | `theke math ano sqrt` |
| `hishabe` | `as` | `ano numpy hishabe np` |

### Exception Handling

| Bangla | Python | Example |
|--------|--------|---------|
| `chesta_koro` | `try` | `chesta_koro:` |
| `dhoro` | `except` | `dhoro ValueError:` |
| `seshe` | `finally` | `seshe:` |
| `uththapon` | `raise` | `uththapon ValueError("Error")` |
| `tulona` | `assert` | `tulona x > 0, "x must be positive"` |

### Memory Management

| Bangla | Python | Example |
|--------|--------|---------|
| `muchhe_dao` | `del` | `muchhe_dao variable` |
| `shorbogrohon` | `global` | `shorbogrohon counter` |
| `osthaniyo` | `nonlocal` | `osthaniyo variable` |

### Special Statements

| Bangla | Python | Example |
|--------|--------|---------|
| `bad_dao` | `pass` | `bad_dao` |
| `porikkha` | `lambda` | `square = porikkha x: x * x` |
| `sathe` | `with` | `sathe open("file.txt") hishabe f:` |

## Data Types

### Basic Types

| Bangla | Python | Description | Example |
|--------|--------|-------------|---------|
| `shongkhya` | `int` | Integer | `age = shongkhya(25)` |
| `tothyo` | `float` | Floating point | `price = tothyo(99.99)` |
| `shobdo` | `str` | String | `name = shobdo("আহমেদ")` |
| `bool_dhoron` | `bool` | Boolean | `is_valid = bool_dhoron(sotti)` |
| `jotil` | `complex` | Complex number | `c = jotil(3, 4)` |

### Collections

| Bangla | Python | Description | Example |
|--------|--------|-------------|---------|
| `talika` | `list` | List | `numbers = talika([1, 2, 3])` |
| `jora` | `tuple` | Tuple | `point = jora((x, y))` |
| `shongroho` | `set` | Set | `unique = shongroho({1, 2, 3})` |
| `shunno_shongroho` | `frozenset` | Frozen set | `immutable = shunno_shongroho({1, 2})` |
| `obhidhan` | `dict` | Dictionary | `person = obhidhan({"name": "Ali"})` |

### Advanced Types

| Bangla | Python | Description | Example |
|--------|--------|-------------|---------|
| `byte_dhara` | `bytes` | Bytes | `data = byte_dhara(b"hello")` |
| `byte_array` | `bytearray` | Byte array | `mutable = byte_array(b"hello")` |
| `range_banao` | `range` | Range | `numbers = range_banao(1, 10)` |

## Control Flow

### Conditional Statements

```python
# Simple if statement
jodi temperature > 30:
    chhap("গরম আবহাওয়া")

# If-elif-else chain
jodi score >= 90:
    grade = "A+"
noile_jodi score >= 80:
    grade = "A"
noile_jodi score >= 70:
    grade = "B"
noile:
    grade = "F"

# Nested conditions
jodi weather == "sunny":
    jodi temperature > 25:
        chhap("Perfect day for swimming")
    noile:
        chhap("Nice weather but a bit cool")
```

### Loops

```python
# For loop with range
er_jonno i moddhe range_banao(5):
    chhap(f"Number: {i}")

# For loop with list
fruits = ["আম", "কলা", "আপেল"]
er_jonno fruit moddhe fruits:
    chhap(f"I like {fruit}")

# While loop
counter = 0
jotokkhon counter < 5:
    chhap(f"Count: {counter}")
    counter += 1

# Loop control
er_jonno i moddhe range_banao(10):
    jodi i == 3:
        chaliye_jao  # Skip 3
    jodi i == 7:
        thamo        # Stop at 7
    chhap(i)
```

### Comprehensions

```python
# List comprehension
squares = [x**2 er_jonno x moddhe range_banao(10)]

# Dictionary comprehension
word_lengths = {word: dhoirgho(word) er_jonno word moddhe words}

# Set comprehension
even_squares = {x**2 er_jonno x moddhe range_banao(10) jodi x % 2 == 0}

# Generator expression
sum_of_squares = jog_koro(x**2 er_jonno x moddhe range_banao(10))
```

## Functions and Classes

### Function Definition

```python
# Simple function
shuru greet(name):
    chhap(f"Hello, {name}!")

# Function with return value
shuru add(a, b):
    phiredao a + b

# Function with default parameters
shuru greet_with_title(name, title="Mr."):
    chhap(f"Hello, {title} {name}!")

# Function with type hints
shuru calculate_area(length: tothyo, width: tothyo) -> tothyo:
    phiredao length * width

# Variable arguments
shuru sum_all(*numbers):
    phiredao jog_koro(numbers)

# Keyword arguments
shuru create_person(**kwargs):
    phiredao obhidhan(kwargs)
```

### Lambda Functions

```python
# Simple lambda
square = porikkha x: x * x

# Lambda with multiple parameters
add = porikkha x, y: x + y

# Lambda in higher-order functions
numbers = [1, 2, 3, 4, 5]
squared = map_koro(porikkha x: x * x, numbers)
even_numbers = filter_koro(porikkha x: x % 2 == 0, numbers)
```

### Class Definition

```python
# Simple class
classh Person:
    shuru __init__(nijei, name, age):
        nijei.name = name
        nijei.age = age
    
    shuru greet(nijei):
        phiredao f"Hi, I'm {nijei.name}, {nijei.age} years old"
    
    shuru birthday(nijei):
        nijei.age += 1

# Class with inheritance
classh Student(Person):
    shuru __init__(nijei, name, age, student_id):
        super().__init__(name, age)
        nijei.student_id = student_id
    
    shuru study(nijei, subject):
        phiredao f"{nijei.name} is studying {subject}"

# Class with properties
classh Circle:
    shuru __init__(nijei, radius):
        nijei._radius = radius
    
    @shojja
    shuru radius(nijei):
        phiredao nijei._radius
    
    @radius.setter
    shuru radius(nijei, value):
        jodi value < 0:
            uththapon ValueError("Radius must be positive")
        nijei._radius = value
    
    @shojja
    shuru area(nijei):
        phiredao 3.14159 * nijei._radius ** 2
```

## Error Handling

### Try-Except Blocks

```python
# Basic exception handling
chesta_koro:
    result = 10 / 0
dhoro ZeroDivisionError:
    chhap("Cannot divide by zero!")

# Multiple exception types
chesta_koro:
    value = shongkhya(neoa("Enter a number: "))
    result = 100 / value
dhoro ValueError:
    chhap("Invalid number format")
dhoro ZeroDivisionError:
    chhap("Cannot divide by zero")

# Catching exception object
chesta_koro:
    risky_operation()
dhoro Exception hishabe e:
    chhap(f"An error occurred: {e}")

# Finally block
chesta_koro:
    file = kholo("data.txt", "r")
    data = file.read()
dhoro FileNotFoundError:
    chhap("File not found")
seshe:
    jodi 'file' moddhe locals():
        file.close()

# Else clause
chesta_koro:
    data = process_data()
dhoro Exception:
    chhap("Error processing data")
noile:
    chhap("Data processed successfully")
seshe:
    chhap("Cleanup completed")
```

### Raising Exceptions

```python
# Raise built-in exception
shuru validate_age(age):
    jodi age < 0:
        uththapon ValueError("Age cannot be negative")
    jodi age > 150:
        uththapon ValueError("Age seems unrealistic")

# Raise custom exception
classh CustomError(Exception):
    bad_dao

shuru do_something():
    uththapon CustomError("Something went wrong")

# Re-raise exception
chesta_koro:
    risky_operation()
dhoro Exception hishabe e:
    chhap(f"Logging error: {e}")
    uththapon  # Re-raise the same exception
```

### Assertions

```python
# Simple assertion
tulona x > 0, "x must be positive"

# Assertion with custom message
tulona isinstance(data, talika), f"Expected list, got {dhoron(data)}"

# Assertions for debugging
shuru divide(a, b):
    tulona b != 0, "Division by zero"
    phiredao a / b
```

## Modern Python Features

### Async/Await Programming

```python
# Async function definition
ashinchronous shuru fetch_data(url):
    # Simulate async operation
    opeksha asyncio.sleep(1)
    phiredao f"Data from {url}"

# Async main function
ashinchronous shuru main():
    result = opeksha fetch_data("https://api.example.com")
    chhap(result)

# Async context manager
ashinchronous sathe aiohttp.ClientSession() hishabe session:
    ashinchronous sathe session.get(url) hishabe response:
        data = opeksha response.text()

# Async for loop
ashinchronous er_jonno item moddhe async_generator():
    process(item)

# Async comprehension
results = [opeksha fetch_data(url) ashinchronous er_jonno url moddhe urls]
```

### Type Annotations

```python
# Function with type hints
shuru process_numbers(numbers: talika[shongkhya]) -> tothyo:
    phiredao jog_koro(numbers) / dhoirgho(numbers)

# Class with type hints
classh BankAccount:
    balance: tothyo
    account_id: shobdo
    
    shuru __init__(nijei, account_id: shobdo, initial_balance: tothyo = 0.0):
        nijei.account_id = account_id
        nijei.balance = initial_balance
    
    shuru deposit(nijei, amount: tothyo) -> shunno:
        nijei.balance += amount

# Generic types
theke typing ano TypeVar, Generic

T = TypeVar('T')

classh Container(Generic[T]):
    shuru __init__(nijei, value: T):
        nijei.value = value
    
    shuru get(nijei) -> T:
        phiredao nijei.value

# Union types
theke typing ano Union, Optional

shuru process_id(user_id: Union[shongkhya, shobdo]) -> shobdo:
    phiredao shobdo(user_id)

# Optional types
shuru find_user(user_id: shongkhya) -> Optional[User]:
    # Returns User object or None
    phiredao database.get_user(user_id)
```

### Context Managers

```python
# File handling with context manager
sathe kholo("data.txt", "r") hishabe file:
    content = file.read()
    chhap(content)

# Multiple context managers
sathe kholo("input.txt", "r") hishabe infile, kholo("output.txt", "w") hishabe outfile:
    data = infile.read()
    outfile.write(data.upper())

# Custom context manager
classh DatabaseConnection:
    shuru __enter__(nijei):
        nijei.connection = database.connect()
        phiredao nijei.connection
    
    shuru __exit__(nijei, exc_type, exc_val, exc_tb):
        nijei.connection.close()

# Using custom context manager
sathe DatabaseConnection() hishabe db:
    db.execute("SELECT * FROM users")
```

### Decorators

```python
# Function decorator
shuru timing_decorator(func):
    shuru wrapper(*args, **kwargs):
        start = time.time()
        result = func(*args, **kwargs)
        end = time.time()
        chhap(f"{func.__name__} took {end - start} seconds")
        phiredao result
    phiredao wrapper

@timing_decorator
shuru slow_function():
    time.sleep(1)
    phiredao "Done"

# Class method decorators
classh MyClass:
    @static_method
    shuru utility_function(x):
        phiredao x * 2
    
    @class_method
    shuru create_instance(cls, value):
        phiredao cls(value)
    
    @shojja
    shuru computed_value(nijei):
        phiredao nijei._value * 2

# Property decorator with setter
classh Temperature:
    shuru __init__(nijei, celsius=0):
        nijei._celsius = celsius
    
    @shojja
    shuru celsius(nijei):
        phiredao nijei._celsius
    
    @celsius.setter
    shuru celsius(nijei, value):
        nijei._celsius = value
    
    @shojja
    shuru fahrenheit(nijei):
        phiredao nijei._celsius * 9/5 + 32
```

### Match-Case Statements (Python 3.10+)

```python
# Simple match-case
mil status:
    khetre "success":
        chhap("Operation successful")
    khetre "error":
        chhap("An error occurred")
    khetre _:
        chhap("Unknown status")

# Match with values
mil response_code:
    khetre 200:
        chhap("OK")
    khetre 404:
        chhap("Not Found")
    khetre 500:
        chhap("Server Error")
    khetre code jodi 400 <= code < 500:
        chhap("Client Error")
    khetre _:
        chhap("Unknown response code")

# Match with objects
mil data:
    khetre {"type": "user", "id": user_id}:
        process_user(user_id)
    khetre {"type": "order", "id": order_id, "amount": amount}:
        process_order(order_id, amount)
    khetre _:
        chhap("Unknown data format")
```

## Best Practices

### Code Organization

```python
# File header with encoding and description
# -*- coding: utf-8 -*-
"""
Module description in Bengali or English.
Author: Your Name
Date: YYYY-MM-DD
"""

# Import organization
# Standard library imports
ano os
ano sys
theke datetime ano datetime

# Third-party imports
ano requests
theke flask ano Flask

# Local imports
theke .utils ano helper_function
theke .models ano User, Product

# Constants
MAX_USERS = 1000
DEFAULT_TIMEOUT = 30
```

### Naming Conventions

```python
# Variables and functions - use descriptive names
user_name = "আহমেদ"
total_amount = 1500.50

# Functions - use verbs
shuru calculate_total(items):
    phiredao jog_koro(item.price er_jonno item moddhe items)

shuru validate_email(email):
    phiredao "@" moddhe email

# Classes - use nouns
classh DatabaseManager:
    bad_dao

classh UserAccount:
    bad_dao

# Constants - use uppercase
MAX_RETRY_ATTEMPTS = 3
DEFAULT_ENCODING = "utf-8"
```

### Error Handling Best Practices

```python
# Be specific with exception types
chesta_koro:
    data = json.loads(response)
dhoro json.JSONDecodeError hishabe e:
    chhap(f"Invalid JSON: {e}")
dhoro KeyError hishabe e:
    chhap(f"Missing key: {e}")

# Use finally for cleanup
file = shunno
chesta_koro:
    file = kholo("data.txt", "r")
    data = file.read()
seshe:
    jodi file:
        file.close()

# Prefer context managers
sathe kholo("data.txt", "r") hishabe file:
    data = file.read()
# File automatically closed
```

### Performance Tips

```python
# Use list comprehensions instead of loops
# Good
numbers = [x**2 er_jonno x moddhe range_banao(100) jodi x % 2 == 0]

# Instead of
numbers = []
er_jonno x moddhe range_banao(100):
    jodi x % 2 == 0:
        numbers.append(x**2)

# Use generators for large datasets
shuru large_fibonacci():
    a, b = 0, 1
    jotokkhon sotti:
        tolotupi a
        a, b = b, a + b

# Use enumerate instead of range(len())
# Good
er_jonno index, value moddhe gonona(items):
    chhap(f"{index}: {value}")

# Instead of
er_jonno i moddhe range_banao(dhoirgho(items)):
    chhap(f"{i}: {items[i]}")
```

### Documentation

```python
shuru calculate_compound_interest(principal: tothyo, rate: tothyo, 
                                 time: tothyo, compound_frequency: shongkhya = 1) -> tothyo:
    """
    Calculate compound interest.
    
    Args:
        principal: Initial amount in Taka
        rate: Annual interest rate (as decimal, e.g., 0.05 for 5%)
        time: Time period in years
        compound_frequency: How many times interest is compounded per year
    
    Returns:
        Final amount after compound interest
    
    Example:
        >>> amount = calculate_compound_interest(10000, 0.05, 2)
        >>> chhap(f"Final amount: {amount}")
        Final amount: 11025.0
    """
    phiredao principal * (1 + rate / compound_frequency) ** (compound_frequency * time)
```

This language reference provides a comprehensive guide to writing effective CodeBangla programs. For more examples and advanced usage, see the main documentation and example projects.
