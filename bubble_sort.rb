def bubble_sort(array)
  n = array.length
  return array if n <= 1

  loop do
    swapped = false

    (n - 1).times do |i|
      if array[i] > array[i + 1]
        array[i], array[i + 1] = array[i + 1], array[i]
        swapped = true
      end
    end

    break unless swapped
  end

  array
end

# Test with the example from The Odin Project
puts "Testing bubble_sort([4,3,78,2,0,2]):"
result = bubble_sort([4,3,78,2,0,2])
puts "Result: #{result.inspect}"
puts "Expected: [0, 2, 2, 3, 4, 78]"
puts

# Additional test cases
puts "Additional tests:"
puts "bubble_sort([5,4,3,2,1]): #{bubble_sort([5,4,3,2,1]).inspect}"
puts "bubble_sort([1,2,3,4,5]): #{bubble_sort([1,2,3,4,5]).inspect}"
puts "bubble_sort([3]): #{bubble_sort([3]).inspect}"
puts "bubble_sort([]): #{bubble_sort([]).inspect}"
puts "bubble_sort([2,2,2,2]): #{bubble_sort([2,2,2,2]).inspect}"
