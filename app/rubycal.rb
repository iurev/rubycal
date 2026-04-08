require "date"
require "json"

CHARS_NUMBER = 3

def days_in_month(year, month)
  Date.new(year, month, -1).day
end

def main
  current_year, current_month = parse_args()

  days_matrix = process(current_year:, current_month:)
  view(days_matrix:, current_month:, current_year:)
end

def parse_args()
  year = ARGV[1]
  month = ARGV[0]

  current_year = if !year.nil?
                   year.to_i
                 else
                   Date.today.year
                 end

  current_month = if !month.nil?
                    month.to_i
                  else
                    Date.today.month
                  end

  [current_year, current_month]
end

def process(current_year:, current_month:)
  number_of_days_in_the_current_month = days_in_month(current_year, current_month)

  days_matrix = []
  current_week_row = []

  day_number = 1
  day_of_the_week_number = 0

  while true
    if Date.new(current_year, current_month, day_number).wday == day_of_the_week_number
      break
    end

    current_week_row.push(" ")
    day_of_the_week_number += 1
  end

  while true
    if day_of_the_week_number > 6
      days_matrix.push(current_week_row)
      current_week_row = []
      day_of_the_week_number = 0

      next
    end

    current_week_row.push(day_number)

    day_of_the_week_number += 1
    day_number += 1


    if day_number > number_of_days_in_the_current_month 
      days_matrix.push(current_week_row)
      break
    end
  end

  days_matrix
end

def view(days_matrix:, current_month:, current_year:)
  result = []

  current_month_name = Date.new(current_year, current_month.to_i, 1).strftime("%B")

  header = "#{current_month_name} #{current_year}"

  days_in_week = 7
  days_of_the_week = Date::DAYNAMES.map do |wd|
    wd[0..1]
  end

  days_matrix.prepend(days_of_the_week)

  days_matrix.each do |row|
    row_view = row.map do |cell, index|
      cell.to_s.rjust(CHARS_NUMBER)
    end
    result.push row_view.join("")
  end

  puts header.center(result[0].length)


  puts result.join("\n")
end

main
