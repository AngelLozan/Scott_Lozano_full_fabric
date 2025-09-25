def find_missing_number (arr, nth: 1)
  return nil if arr.empty? || nth < 1
  
  num_set = arr.to_set
  
  min_val = arr.min
  max_val = arr.max

  
  missing_count = 0
  current = min_val

  return current unless arr.length > 1
  
  while current <= max_val
    unless num_set.include?(current)
      missing_count += 1
      return current if missing_count == nth
    end
    current += 1
  end
  
  return nil unless missing_count > 0

  current
end