# ==============================================================================
# OLAP ANALYSIS OF FRUIT SALES IN SUPERMARKETS
# University: Oran1 Ahmed Ben Bella
# Faculty: Exact and Applied Sciences
# Department: Computer Science
# Module: Data Warehousing and Data Mining
# Author: Ouhassine Wissal Ouarda / ADSI
# ==============================================================================

cat("\n")
cat("╔════════════════════════════════════════════════════════════════╗\n")
cat("║          OLAP ANALYSIS - FRUIT SALES IN SUPERMARKETS          ║\n")
cat("║           Data Warehousing and Data Mining Project            ║\n")
cat("╚════════════════════════════════════════════════════════════════╝\n\n")

# ==============================================================================
# PART 1: LOAD LIBRARIES
# ==============================================================================

cat("═══ PHASE 1: LOADING LIBRARIES ═══\n\n")

library(plotly)
library(dplyr)

cat("✓ Libraries loaded successfully\n\n")

# ==============================================================================
# PART 2: DATA GENERATION
# ==============================================================================

cat("═══ PHASE 2: DATA GENERATION ═══\n\n")

set.seed(123)

supermarkets <- c("s1", "s2", "s3", "s4", "s5")
fruits <- c("orange", "kiwi", "banane", "citron")
years <- c(2023, 2024, 2025)

df <- expand.grid(
  supermarche = supermarkets,
  fruit = fruits,
  annee = years
)

df$quantite <- sample(0:100, nrow(df), replace = TRUE)

zones <- c("Nord", "Sud", "Est", "Ouest", "Nord")
df$zone <- zones[match(df$supermarche, supermarkets)]

cat("✓ Initial dataset generated\n")
cat("  • Supermarkets:", length(supermarkets), "\n")
cat("  • Fruits:", length(fruits), "\n")
cat("  • Years:", length(years), "\n")
cat("  • Total rows:", nrow(df), "\n\n")

cat("Preview of first 10 rows:\n")
print(head(df, 10))
cat("\n")

# ==============================================================================
# PART 3: DATA CLEANING
# ==============================================================================

cat("═══ PHASE 3: DATA CLEANING ═══\n\n")

# STEP 1: Remove forbidden sales - s2 cannot sell bananas or lemons
cat("→ Step 1: Removing forbidden sales (s2 selling bananas or lemons)...\n")

forbidden_s2 <- df$supermarche == "s2" & df$fruit %in% c("banane", "citron")
cat("  • Forbidden rows detected:", sum(forbidden_s2), "\n")

df <- df[!(df$supermarche == "s2" & df$fruit %in% c("banane", "citron")), ]
cat("  • Rows after removal:", nrow(df), "\n\n")

# STEP 2: Remove kiwi sales in 2024
cat("→ Step 2: Removing kiwi sales in 2024...\n")

forbidden_kiwi_2024 <- df$fruit == "kiwi" & df$annee == 2024
cat("  • Kiwi sales in 2024 detected:", sum(forbidden_kiwi_2024), "\n")

df <- df[!(df$fruit == "kiwi" & df$annee == 2024), ]
cat("  • Rows after removal:", nrow(df), "\n\n")

# STEP 3: Verify numeric values (quantity between 0 and 100)
cat("→ Step 3: Verifying numeric values...\n")

valid_quantity <- all(df$quantite >= 0 & df$quantite <= 100)
cat("  • All quantities valid (0-100):", valid_quantity, "\n")

missing_values <- sum(is.na(df))
cat("  • Missing values:", missing_values, "\n")

df <- na.omit(df)
cat("  • Rows after cleaning:", nrow(df), "\n\n")

# STEP 4: Remove duplicates
cat("→ Step 4: Removing duplicates...\n")

duplicates <- sum(duplicated(df))
cat("  • Duplicates detected:", duplicates, "\n")

df <- unique(df)
cat("  • Rows after duplicate removal:", nrow(df), "\n\n")

# STEP 5: Finalize clean dataset
df_clean <- df

cat("✓ Data cleaning completed\n")
cat("  • Final dataset rows:", nrow(df_clean), "\n")
cat("  • Final dataset structure:\n")
str(df_clean)
cat("\n")

# ==============================================================================
# PART 4: OLAP OPERATIONS AND VISUALIZATIONS
# ==============================================================================

cat("═══ PHASE 4: OLAP OPERATIONS ═══\n\n")

# VISUALIZATION 1: COMPLETE OLAP CUBE
cat("→ Visualization 1: Complete OLAP Cube (Year, Zone, Fruit)\n\n")

plot1 <- plot_ly(
  data = df_clean,
  x = ~annee,
  y = ~zone,
  z = ~fruit,
  color = ~quantite,
  colors = c("blue", "cyan", "yellow", "orange", "red"),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 5)
) %>%
  layout(
    title = "Complete OLAP Cube: Year, Zone, Fruit",
    scene = list(
      xaxis = list(title = "Year"),
      yaxis = list(title = "Zone"),
      zaxis = list(title = "Fruit")
    )
  )

print(plot1)

# VISUALIZATION 2: SLICE - Filter for year 2025
cat("→ Visualization 2: SLICE Operation - Sales in 2025\n\n")

df_slice_2025 <- df_clean %>% filter(annee == 2025)

cat("  • Rows in 2025:", nrow(df_slice_2025), "\n\n")

plot2 <- plot_ly(
  data = df_slice_2025,
  x = ~annee,
  y = ~zone,
  z = ~fruit,
  color = ~quantite,
  colors = c("blue", "cyan", "yellow", "orange", "red"),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 5)
) %>%
  layout(
    title = "SLICE Operation: Sales in 2025 Only",
    scene = list(
      xaxis = list(title = "Year"),
      yaxis = list(title = "Zone"),
      zaxis = list(title = "Fruit")
    )
  )

print(plot2)

# VISUALIZATION 3: DICE - Select sales with quantity > 50
cat("→ Visualization 3: DICE Operation - High Sales (Quantity > 50)\n\n")

df_dice_50 <- df_clean %>% filter(quantite > 50)

cat("  • Rows with quantity > 50:", nrow(df_dice_50), "\n\n")

plot3 <- plot_ly(
  data = df_dice_50,
  x = ~annee,
  y = ~zone,
  z = ~fruit,
  color = ~quantite,
  colors = c("yellow", "orange", "red"),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6)
) %>%
  layout(
    title = "DICE Operation: Best Sales (Quantity > 50)",
    scene = list(
      xaxis = list(title = "Year"),
      yaxis = list(title = "Zone"),
      zaxis = list(title = "Fruit")
    )
  )

print(plot3)

# VISUALIZATION 4: SLICE + DICE - Years 2023 & 2024, quantity > 40
cat("→ Visualization 4: SLICE + DICE - Years 2023-2024, Quantity > 40\n\n")

df_slice_dice <- df_clean %>% 
  filter(annee %in% c(2023, 2024) & quantite > 40)

cat("  • Rows matching criteria:", nrow(df_slice_dice), "\n\n")

plot4 <- plot_ly(
  data = df_slice_dice,
  x = ~annee,
  y = ~zone,
  z = ~fruit,
  color = ~quantite,
  colors = c("green", "yellow", "orange", "red"),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 6)
) %>%
  layout(
    title = "SLICE + DICE: Years 2023-2024, Quantity > 40",
    scene = list(
      xaxis = list(title = "Year"),
      yaxis = list(title = "Zone"),
      zaxis = list(title = "Fruit")
    )
  )

print(plot4)

# VISUALIZATION 5: ROLL-UP - Group acidic fruits
cat("→ Visualization 5: ROLL-UP Operation - Grouping Acidic Fruits\n\n")

df_rollup <- df_clean %>%
  mutate(famille_fruit = ifelse(fruit %in% c("orange", "citron"), "acide", "autre"))

df_rollup_agg <- df_rollup %>%
  group_by(annee, zone, famille_fruit) %>%
  summarise(quantite_totale = sum(quantite), .groups = "drop")

cat("  • Grouped data preview:\n")
print(head(df_rollup_agg, 10))
cat("\n")

plot5 <- plot_ly(
  data = df_rollup_agg,
  x = ~annee,
  y = ~zone,
  z = ~famille_fruit,
  color = ~quantite_totale,
  colors = c("lightblue", "purple", "magenta", "red"),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 8)
) %>%
  layout(
    title = "ROLL-UP: Grouping Acidic Fruits (Orange + Lemon)",
    scene = list(
      xaxis = list(title = "Year"),
      yaxis = list(title = "Zone"),
      zaxis = list(title = "Fruit Family")
    )
  )

print(plot5)

# VISUALIZATION 6: DRILL-DOWN - Detailed analysis of s4 and s5 in North zone
cat("→ Visualization 6: DRILL-DOWN - Supermarkets s4 & s5 in North Zone\n\n")

df_drilldown <- df_clean %>%
  filter(supermarche %in% c("s4", "s5") & zone == "Nord")

cat("  • Rows for s4 & s5 in North:", nrow(df_drilldown), "\n\n")

plot6 <- plot_ly(
  data = df_drilldown,
  x = ~annee,
  y = ~supermarche,
  z = ~fruit,
  color = ~quantite,
  colors = c("cyan", "blue", "magenta", "yellow", "red"),
  type = "scatter3d",
  mode = "markers",
  marker = list(size = 7)
) %>%
  layout(
    title = "DRILL-DOWN: Supermarkets s4 & s5 in North Zone",
    scene = list(
      xaxis = list(title = "Year"),
      yaxis = list(title = "Supermarket"),
      zaxis = list(title = "Fruit")
    )
  )

print(plot6)

# ==============================================================================
# PART 5: SUMMARY STATISTICS
# ==============================================================================

cat("\n═══ PHASE 5: SUMMARY STATISTICS ═══\n\n")

cat("┌─── Sales by Fruit ───┐\n")
sales_by_fruit <- df_clean %>%
  group_by(fruit) %>%
  summarise(
    total_quantity = sum(quantite),
    avg_quantity = round(mean(quantite), 2),
    transactions = n()
  ) %>%
  arrange(desc(total_quantity))
print(sales_by_fruit)

cat("\n┌─── Sales by Zone ───┐\n")
sales_by_zone <- df_clean %>%
  group_by(zone) %>%
  summarise(
    total_quantity = sum(quantite),
    avg_quantity = round(mean(quantite), 2),
    transactions = n()
  ) %>%
  arrange(desc(total_quantity))
print(sales_by_zone)

cat("\n┌─── Sales by Year ───┐\n")
sales_by_year <- df_clean %>%
  group_by(annee) %>%
  summarise(
    total_quantity = sum(quantite),
    avg_quantity = round(mean(quantite), 2),
    transactions = n()
  ) %>%
  arrange(annee)
print(sales_by_year)

cat("\n┌─── Sales by Supermarket ───┐\n")
sales_by_supermarket <- df_clean %>%
  group_by(supermarche, zone) %>%
  summarise(
    total_quantity = sum(quantite),
    avg_quantity = round(mean(quantite), 2),
    transactions = n(),
    .groups = "drop"
  ) %>%
  arrange(desc(total_quantity))
print(sales_by_supermarket)

# ==============================================================================
# PART 6: EXPORT RESULTS
# ==============================================================================

cat("\n═══ PHASE 6: EXPORT RESULTS ═══\n\n")

if(!dir.exists("exports")) {
  dir.create("exports")
  cat("✓ 'exports' folder created\n")
}

write.csv(df_clean, "exports/clean_fruit_sales_data.csv", row.names = FALSE)
write.csv(sales_by_fruit, "exports/sales_by_fruit.csv", row.names = FALSE)
write.csv(sales_by_zone, "exports/sales_by_zone.csv", row.names = FALSE)
write.csv(sales_by_year, "exports/sales_by_year.csv", row.names = FALSE)
write.csv(sales_by_supermarket, "exports/sales_by_supermarket.csv", row.names = FALSE)

cat("✓ CSV files exported to 'exports/'\n")
cat("  • clean_fruit_sales_data.csv\n")
cat("  • sales_by_fruit.csv\n")
cat("  • sales_by_zone.csv\n")
cat("  • sales_by_year.csv\n")
cat("  • sales_by_supermarket.csv\n")

# ==============================================================================
# FINAL REPORT
# ==============================================================================

cat("\n")
cat("╔════════════════════════════════════════════════════════════════╗\n")
cat("║                      FINAL REPORT                              ║\n")
cat("╠════════════════════════════════════════════════════════════════╣\n")
cat("║ ✓ Data generation completed                                    ║\n")
cat(sprintf("║   • %d total transactions                                  ║\n", nrow(df_clean)))
cat(sprintf("║   • %d supermarkets                                        ║\n", length(supermarkets)))
cat(sprintf("║   • %d fruit types                                         ║\n", length(fruits)))
cat(sprintf("║   • %d years analyzed                                      ║\n", length(years)))
cat("║                                                                ║\n")
cat("║ ✓ Data cleaning performed                                      ║\n")
cat("║   • Business constraints applied                               ║\n")
cat("║   • Invalid values removed                                     ║\n")
cat("║   • Duplicates eliminated                                      ║\n")
cat("║                                                                ║\n")
cat("║ ✓ OLAP operations executed                                     ║\n")
cat("║   • Complete OLAP cube visualized                              ║\n")
cat("║   • SLICE operation (year 2025)                                ║\n")
cat("║   • DICE operation (quantity > 50)                             ║\n")
cat("║   • SLICE + DICE combined                                      ║\n")
cat("║   • ROLL-UP (fruit families)                                   ║\n")
cat("║   • DRILL-DOWN (supermarkets s4, s5)                           ║\n")
cat("║                                                                ║\n")
cat("║ ✓ Visualizations generated                                     ║\n")
cat("║   • 6 interactive 3D charts created                            ║\n")
cat("║                                                                ║\n")
cat("║ ✓ Exports completed                                            ║\n")
cat("║   • 5 CSV files exported                                       ║\n")
cat("╚════════════════════════════════════════════════════════════════╝\n")

cat("\n🎯 PROJECT COMPLETED SUCCESSFULLY!\n")
cat("📁 Check 'exports/' folder for results\n")
cat("📊 All OLAP visualizations displayed\n\n")