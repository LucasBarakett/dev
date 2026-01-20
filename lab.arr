use context starter2024
# ordering 5 identical shirts that have same "color"
5 * (12 + (string-length("color") * 1))

# ordering 5 identical shirts that have differnt "color"
5 * (12 + (string-length("color") * 3))




# ordering 3 identical shirts that have same "color"
3 * (12 + (string-length("color") * 3))

# ordering 2 identical shirts that have differnt "color"
2 * (12 + (string-length("color") * 3))
(81 + 54)
#135 is the total cost 



#poster printing problem 
perimeter = 2 * (420 + 594)
cost= perimeter * 0.10
#poster with a length of 420 and a width of 594
((420 * 594) * 0.01)

#string design 
"Designs for everyone!"
"red"
"blue"
"gold"
"red" + "gold"
#Traffic Light


rectangle(40, 100, "solid", "black")
circle(30, "solid", "red")
circle(30, "solid", "green")
circle(30, "solid", "orange")


overlay-align("center", "top",
  circle(15, "solid", "green"),
  rectangle(40, 100, "solid", "black"))
overlay-align("center", "middle",
  circle(15, "solid", "orange"),
  rectangle(40, 100, "solid", "black"))

overlay-align("center", "top",
  circle(15, "solid", "red"), rectangle(40, 100, "solid", "black"))
overlay-align("center", "middle",
  circle(15, "solid", "orange"), rectangle(40, 100, "solid", "black"))
overlay-align("center", "bottom",
  circle(15, "solid", "green"), rectangle(40, 100, "solid", "black"))


body= rectangle(40, 100, "solid", "black")

red= circle(15, "solid", "red")
orange= circle(15, "solid", "orange")
green= circle(15, "solid", "green")


image1 = overlay-xy(red, 0, 0, body)
image2 = overlay-xy(red, 0, -40, image1)
image3 = overlay-xy(red, 0, -80, image2)










diamond= rotate(45, square(140, "solid", "gray"))
badge = overlay(radial-star(8, 28, 64, "solid", "dark green"), diamond)
label = overlay(text("GO!", 20, "black"), badge) 
label