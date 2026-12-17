# Aufgabe 1 - Bäckerei in R
# read.csv2, weil die Datei ; als Trennzeichen und , als Dezimalzeichen hat
teiglinge <- read.csv2("daten/teiglinge.csv")

# Kontrolle der ersten Gewichte gegen die Datei: 79,3; 79,3; 79,9; 79,8 ...
head(teiglinge, 10)

# is_ok: 80 g ± 1,5 g -> 78,5 bis 81,5 g ist in Toleranz, leere Gewichte bleiben NA
teiglinge$is_ok <- ifelse(is.na(teiglinge$gewicht_g), NA,
  ifelse(teiglinge$gewicht_g >= 78.5 & teiglinge$gewicht_g <= 81.5, "in_Toleranz", "ausserhalb"))

# Kreuztabelle Backlinie x is_ok und Chi-Quadrat-Test
tabelle <- table(teiglinge$linie, teiglinge$is_ok)
tabelle
chisq.test(tabelle)
