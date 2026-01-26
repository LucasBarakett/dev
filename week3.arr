use context starter2024
fun choose-hat(temp-in-C :: Number) -> String:
  doc: "determines appropriate head gear, with below 10 C a wintwr hat, above nothing"
  if temp-in-C <= 10:
    "winter hat"
  else:
    "no hat"
  end
where:
  choose-hat(15) is "no hat"
  choose-hat(5) is "winter hat"
  choose-hat(10) is "winter hat"
end


fun choose-outfit(temp-in-C :: Number) -> String:
  doc: "determines appropriate head gear, with below 10 C a wintwr hat, above nothing always adds glasses"
  if temp-in-C <= 10:
    "winter hat" + "add glasses"
  else:
    "no hat" + "add glasses"
  end
where:
  choose-outfit(15) is "no hat" + "add glasses"
  choose-outfit(5) is "winter hat" + "add glasses"
  choose-outfit(10) is "winter hat" + "add glasses"
 
  
      
   fun 
    choose-hat(temp-in-C :: Number, yes-visor :: Boolean) -> String:
    doc: "determines what kind of headgear will be worn if the temperature is above 30C in addition to adding a visor if availiable"
    if yes-visor == true:
          ask:
        | yes-visor == true then: "visor"
        | otherwise: "no visor"
      end
        if temp-in-C >= 30:
      ask:
        | temp-in-C < 30 then: "winter hat"
        | temp-in-C >= 30 then: "sun hat"
        | otherwise: "no hat"
        end
      where:
        choose-hat(9, false) is "winter hat"
        choose-hat(25, false) is "winter hat"
        choose-hat(32, true) is "sun hat" + "visor"
        choose-hat(47, true) is "sun hat" + "visor"
      end
      
      fun
        limit-temperature(min-safe :: number, max-safe :: number, temperature :: number) -> String:
        if min-safe <= 0:
          ask:
            | min-safe = 0 then: "increase temperature"
            | min-safe < 0 then: "increase temperature"
            | min-safe > 0 then: "no temperature increase"
          end
          if min-max >= 100:
          | min-max = 100 then: "decrease temperature"
          | min-max < 100 then: "no change to temperature"
          | min-max > 100 then: "decrease temperature"
          end
          where: 
          limit-temperature(45) is 45