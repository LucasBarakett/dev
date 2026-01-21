use context starter2024


fun pen-cost(
    num-pens :: Number, 
    message :: String) -> Number:
  doc: ""
  num-pens * (5 + (string-length(message) * 0.10))
end

pen-cost(4, "Hello")

check:
  pen-cost(4, "Hello") is 22
end



fun temperature(Celsisus :: Number) -> Number:
  doc: "Farrenheit to celsius conversion"
  (Celsisus - 32) * 5/9
where:
  temperature(0) is (0 - 32) * 5/9
  temperature(32) is (32 - 32) * 5/9
  
end

fun conversion(Celsisus :: Number) -> Number:
  doc: "Celsisus to farreneit conversion"
  (Celsisus * 5/9) - 32
where:
  conversion(0) is (0 * 5/9) - 32
  conversion(32) is (32 * 5/9) - 32
  
end



fun flag(white :: String,
    blue :: String,
    orange :: String) -> Image:frame(
    above(rectangle(120, 30, "solid","white"),
      above(rectangle(120, 30, "solid","blue"),
        rectangle(120, 30, "solid","orange"))))
end

flag("White", "blue", "orange")