````markdown
# FULL FABRIC TEST 🧪

A compact Ruby project that defines and tests a function to find the **n-th missing number** in a sequence of positive integers.

---

## 📜 Problem Statement

> Write a method that, given an unsorted array of unique integers, finds and returns the **n-th missing number** as if that array formed a continuous sequence starting from `1`, defaulting to the first missing number.

### Method Signature

```ruby
def find_missing_number(arr, nth: 1); end
````

### Constraints & Notes

* **Input**:

  * `arr` is an array of **unique**, **positive** integers (may be empty).
  * `nth` (optional) is an integer ≥ 1, representing which missing number to return.
* The theoretical sequence **always starts at 1** and extends infinitely.
* You may assume the method is always called with valid input.

---

## 🗂️ Project Structure

```
.
├── missing_number.rb         # Implementation of `find_missing_number`
└── missing_number_test.rb    # Minitest suite to verify correctness
```

---

## 🚀 Getting Started

### Prerequisites

* **Ruby** ≥ 3.2.7 (or any modern Ruby 3.x)

### Installation

Clone the repository and move into its directory:

```bash
git clone <your-repo-url>
cd <your-repo-name>
```

---

## 🧩 Usage

Require the file and call the method:

```ruby
require_relative "missing_number"

puts find_missing_number([2, 3, 7])         # => 1   (first missing number)
puts find_missing_number([2, 3, 7], nth: 2) # => 4   (second missing number)
```

---

## 🧪 Running Tests

This project uses **Minitest**, which ships with Ruby.

Run the test suite:

```bash
ruby missing_number_test.rb
```

You should see green dots (`.`) for passing tests.

---

## 💡 Example Scenarios

| Input Array    | nth | Missing Number |
| -------------- | --- | -------------- |
| `[2, 3, 7]`    | 1   | 1              |
| `[2, 3, 7]`    | 2   | 4              |
| `[1, 2, 3, 4]` | 1   | 5              |
| `[]`           | 3   | 3              |

---

## 📄 License

This project is provided as-is for demonstration and testing purposes.

```
```
