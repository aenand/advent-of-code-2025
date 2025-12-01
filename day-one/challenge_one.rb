starting_point = 50
MIN_VALUE = 0
MAX_VALUE = 99
password = 0
current_value = starting_point

def move_left(current_value, number)
  new_current_value = current_value - number
  while new_current_value < MIN_VALUE
    new_current_value = new_current_value + 100
  end
  new_current_value
end

def move_right(current_value, number)
  new_current_value = current_value + number
  while new_current_value > MAX_VALUE
    new_current_value  = new_current_value - 100
  end
  new_current_value
end

File.read('./input.txt').each_line do |line|
  line.strip!
  direction = line[0]
  number = line.slice(1..).to_i
  case direction
  when 'L'
    current_value = move_left(current_value, number)
  when 'R'
    current_value = move_right(current_value, number)
  else
    puts 'Error'
  end

  password = password + 1 if current_value == 0
end
puts password