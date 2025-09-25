require_relative 'missing_number'

class TestMissingNumber
  def self.run_tests
    puts "Running tests for find_missing_number...\n\n"
    
    test_basic_functionality
    required_tests
    test_edge_cases
    test_various_sequences
    
    puts "\n✅ All tests completed!"
  end
  
  private
  
  def self.test_basic_functionality
    puts "=== Basic Functionality Tests ==="
    
    arr = [3, 7, 1, 9, 6]
    
    assert_equal(find_missing_number(arr, nth: 1), 2, "1st missing number")
    assert_equal(find_missing_number(arr, nth: 2), 4, "2nd missing number") 
    assert_equal(find_missing_number(arr, nth: 3), 5, "3rd missing number")
    assert_equal(find_missing_number(arr, nth: 4), 8, "4th missing number")

    puts
  end

  def self.required_tests
    puts "=== Required Example Tests ==="

    arr2 = [4, 3, 6, 2, 1, 7]
    arr3 = [4, 3, 6, 2, 1, 7, 9]
    arr4 = [4, 3, 6, 2, 1, 7, 9]
    
    assert_equal(find_missing_number(arr2), 5, "Example 1 Test")
    assert_equal(find_missing_number(arr3, nth: 2), 8, "Example 2 Test")
    assert_equal(find_missing_number(arr4, nth: 3), 10, "Example 3 Test")

    puts
  end
  
  def self.test_edge_cases
    puts "=== Edge Cases ==="
    
    assert_equal(find_missing_number([], nth: 1), nil, "Empty array")

  
    assert_equal(find_missing_number([5], nth: 1), 5, "Single element array")
    

    assert_equal(find_missing_number([1, 2, 3, 4, 5], nth: 1), nil, "No missing numbers")
    
    assert_equal(find_missing_number([1, 5], nth: 1), 2, "Many missing - 1st")
    assert_equal(find_missing_number([1, 5], nth: 2), 3, "Many missing - 2nd") 
    assert_equal(find_missing_number([1, 5], nth: 3), 4, "Many missing - 3rd")
    
    puts
  end
  
  def self.test_various_sequences
    puts "=== Various Sequences ==="
    
    arr = [-2, 1, -5] 
    assert_equal(find_missing_number(arr, nth: 1), -4, "Negative numbers - 1st")
    assert_equal(find_missing_number(arr, nth: 2), -3, "Negative numbers - 2nd")
    assert_equal(find_missing_number(arr, nth: 4), 0, "Negative numbers - 4th")
    
    arr = [10, 20]
    assert_equal(find_missing_number(arr, nth: 1), 11, "Large gap - 1st")
    assert_equal(find_missing_number(arr, nth: 5), 15, "Large gap - 5th")
    assert_equal(find_missing_number(arr, nth: 9), 19, "Large gap - 9th")
    
    puts
  end
  
  def self.assert_equal(actual, expected, description)
    if actual == expected
      puts "✅ PASS: #{description} (got #{actual})"
    else
      puts "❌ FAIL: #{description} (expected #{expected}, got #{actual})"
    end
  end
end

if __FILE__ == $0
  TestMissingNumber.run_tests
end