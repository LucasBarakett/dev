use context dcic2024

include csv
include data-source
import math as M
import statistics as S
import lists as L


mpg = load-table:
  manufacturer :: String,
  model :: String,
  displ :: Number,
  year :: Number, 
  cyl :: Number,
  trans :: String,
  drv :: String,
  cty :: Number, 
  hwy :: Number, 
  fl :: String, 
  class1 :: String

source: csv-table-file("mpg.csv", default-options)
      

  sanitize displ using num-sanitizer 
  sanitize year using num-sanitizer 
  sanitize cyl using num-sanitizer 
  sanitize cty using num-sanitizer 
  sanitize hwy using num-sanitizer 
  
end

#extracts cty from the table and provides it as a list
mpg.get-column("cty")




#accumulation
displ-list = mpg.get-column("displ")

fun count-displ-acc(acc, l):
  doc: "Takes values from engine displacement list and counts which values are greater than 3"
  cases (List) l:
    | empty => acc
    | link(f, r) =>
      if f > 3.0:
        count-displ-acc(acc + 1, r)
      else:
        count-displ-acc(acc, r)
      end
  end
end

fun my-count-displ(l):
  count-displ-acc(0, l)
end

check "counts cars with displacement > 3.0":
  my-count-displ([list: 1.8, 5.3, 4.7]) is 2
  my-count-displ([list: 1.6, 1.8, 2.0]) is 0
  my-count-displ([list: 6.2])            is 1
  my-count-displ([list:])                is 0
end

displ-count=my-count-displ(displ-list)
displ-count




#Selection
hwy-list = mpg.get-column("hwy")
fun select-hwy(l):
  doc: "Takes values from Highway mileage list and creates a new list wiht only values abover 30"
  cases (List) l:
    | empty => empty
    | link(f, r) =>
      if f > 30:
        link(f, select-hwy(r))
      else:
        select-hwy(r)
      end
  end
end

check "selects cars with hwy MPG > 30":
  select-hwy([list: 29, 31, 44]) is [list: 31, 44]
  select-hwy([list: 17, 19, 20]) is [list: ]
  select-hwy([list: 37])         is [list: 37]
  select-hwy([list:])            is [list: ]
end
hwy-count=select-hwy(hwy-list)
hwy-count





#Scalar Processing 
cyl-list = mpg.get-column("cyl")
fun sum-cyl(l):
  doc: "Takes cylinder list and creates a combined sum of all values in the list"
  cases (List) l:
    | empty => 0
    | link(f, r) =>
      f + sum-cyl(r)
  end
end
check "sums all cylinder values":
  sum-cyl([list: 4, 6, 8]) is 18
  sum-cyl([list: 4, 4, 4]) is 12
  sum-cyl([list: 8])       is 8
  sum-cyl([list:])         is 0
end
sum-count=sum-cyl(cyl-list)
sum-count




#Transformation 
cty-list = mpg.get-column("cty")
fun convert-cty(l):
  doc: "Takes all values from city mileage list and multiplies them by a conversion rate to calculate Kilometers per litre"
  cases (List) l:
    | empty => empty
    | link(f, r) =>
      link(f * 0.425, convert-cty(r))
  end
end

check "converts city MPG to km/L":
  convert-cty([list: 18, 21, 28]) is [list: 7.65, 8.925, 11.9]
  convert-cty([list: 14])         is [list: 5.95]
  convert-cty([list:])            is [list: ]
end
cty-count=convert-cty(cty-list)
cty-count

