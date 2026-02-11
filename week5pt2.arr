use context dcic2024

import math as M
import statistics as S




weather = table: city, temp-c, humidity, wind-kph, condition, date
  row: "London", 13, 75, 20, "cloudy", "2026-03-01"
  row: "Manchester", 11, 84, 26, "rainy", "2026-03-01"
  row: "Edinburgh", 8, 82, 32, "windy", "2026-03-01"
  row: "Cardiff", 14, 78, 24, "drizzle", "2026-03-01"
  row: "Belfast", 10, 86, 30, "rainy", "2026-03-01"
  row: "Plymouth", 13, 80, 28, "partly-cloudy", "2026-03-01"
  row: "Norwich", 12, 70, 18, "sunny", "2026-03-01"
  row: "Inverness", 6, 88, 35, "rainy", "2026-03-01"
  row: "Oxford", 12, 72, 16, "partly-cloudy", "2026-03-01"
  row: "York", 10, 77, 22, "cloudy", "2026-03-01"
end

#What is the first value in the list? #13
#What is the last value? #10
#What is the value at index 4? #10
#How many elements does the list have? #10


#Use member to check whether "foggy" and "rainy" appear in the condition column.       both false 

#Use distinct to produce a list of unique conditions. How many unique conditions are there?

#[list: 11, 8, 14, 13, 6, 12, 10]  7 distinct 

#Use length on both the original and distinct lists to find how many duplicates were removed.

#3 were removed 

#Use map to convert each wind speed from km/h to miles per hour (multiply by 0.621371).


#map(lam(n): (n * (0.621371)) end, temp-c)

#[list:
#Item 16.835081, 
#Item 24.970968, 
#Item 38.699194, 
#Item 46.21371, 
#Item 58.077823, 
#Item 67.456452, 
#Item 73.728226, 
#Item 87.456452, 
#Item 96.21371]

#Extract the humidity column from the weather table. Use filter to keep only humidity readings above 80. How many cities have high humidity?

#[list: 84, 82, 86, 88]

#filter(lam(n): n > 2 end, [list: 1, 2, 3, 4])


#Use fold to calculate the total of all wind speeds in the wind-kph column.      251


#Use fold to count how many humidity readings are above 80. Your accumulator should start at 0 and add 1 each time a value exceeds 80.

#4


#filter(lam(n): n > 80 end, humidity)
#fold(lam(acc, n): acc + n end, 0, humidity)

#readings = filter(lam(t): t > 80 end, humidity)
#total = fold(lam(acc, t): acc + t end, 0, readings)

#average = total / length(warm-temps)

#Use map to categorise each wind speed into a string: "calm" (below 20), "breezy" (20-29), or "strong" (30+).
#Use filter to keep only the "strong" entries.
#Use length to count how many cities have strong winds.


#map(num-tostring, wind)
# [list: "1", "2", "3"]

#filter(lam(n): n > 30 end, wind)