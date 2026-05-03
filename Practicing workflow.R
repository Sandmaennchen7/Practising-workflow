
raw_data <- c(read.csv2("practise_data.csv"))
df <- data.frame (Combined = raw.data)

# 2. Daten voneinander trennen
# Methode: Mathematisch (da das Jahr vor dem Punkt steht)
# Wir nehmen die erste Spalte [, 1], egal wie sie heißt
raw_values <- as.character(df[, 1]) 
df$Combined_Num <- as.numeric(raw_values)

# Jetzt die Trennung mit der neuen, sicher numerischen Spalte
df$Year <- floor(df$Combined_Num)
df$Athletes <- round((df$Combined_Num - df$Year) * 1000)

# Zur Kontrolle:
head(df)
df$Year <- floor(df$Combined)                  # floor() schneidet die Nachkommastellen ab
df$Athletes <- round((df$Combined - df$Year) * 1000) # Differenz berechnen und in Ganzzahl wandeln

plot(df$Year,df$Athletes)