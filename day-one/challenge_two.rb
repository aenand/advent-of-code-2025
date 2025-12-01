starting_point = 50
MIN_VALUE = 0
MAX_VALUE = 99
password = 0
current_value = starting_point

File.read('./input.txt').each_line do |line|
  line.strip!
  direction = line[0]
  number = line.slice(1..).to_i
  movement = number % 100
  password = password + (number / 100)
  starting_value = current_value
  case direction
  when 'L'
    current_value = current_value - movement
  when 'R'
    current_value = current_value + movement
  else
    puts 'Error'
  end
  if current_value < MIN_VALUE
    current_value = current_value + 100
    password = password + 1 if starting_value != 0
  elsif current_value > MAX_VALUE
    current_value = current_value - 100
    password = password + 1 if starting_value != 0
  else
    password = password + 1 if current_value == 0
  end
end
puts password