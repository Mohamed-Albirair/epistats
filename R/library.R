#------------------------------------------------------------------------------#
# Applied Bistatistics and Epidemiology Concepts
#
# Author: Mohamed Albirair, MBBS, MPH, PhD (credit: Pedro Nascimento de Lima)
#------------------------------------------------------------------------------#


## Load libraries
library(tidyverse)

## load settings
s <- yaml::read_yaml(here::here("settings.yml"))

# Home folder
s$home_dir <- here::here()

# R code
if (!exists("r_root")) {
      r_root       <- here::here("R")
}

s$data_dir    <- here::here(s$home_dir, "data")
s$fnx_dir     <- here::here(r_root, "fnx")
s$scripts_dir <- here::here(r_root, "scripts")
s$outputs_dir <- here::here(r_root, "outputs")


# Source functions
invisible(sapply(X   = paste0(list.files(path       = s$fnx_dir,
                                         pattern    = "*.R",
                                         full.names = TRUE)),
                 FUN = source, echo = F))


## Load functions/scripts from URLs
#-----check if connected to the internet:
# https://stackoverflow.com/questions/5076593/how-to-determine-if-you-have-an-internet-connection-in-r
if (curl::has_internet()) {
      # `not it`
      source("https://raw.githubusercontent.com/Mohamed-Albirair/my-R-functions/refs/heads/main/R/misc/notin.R")

      # ggplot theme_caviz
      source("https://raw.githubusercontent.com/Mohamed-Albirair/my-R-functions/refs/heads/main/R/viz_ggplot/theme_caviz.R")

      # Report missing
      # source("https://raw.githubusercontent.com/Mohamed-Albirair/my-R-functions/refs/heads/main/R/misc/report_missing.R")
      source("https://raw.githubusercontent.com/Mohamed-Albirair/my-R-functions/refs/heads/main/R/misc/report_missing.R")

      # Convert probability to rate
      source("https://raw.githubusercontent.com/Mohamed-Albirair/my-R-functions/refs/heads/main/R/epi/prob_to_rate.R")

      # Convert rate to probability
      source("https://raw.githubusercontent.com/Mohamed-Albirair/my-R-functions/refs/heads/main/R/epi/rate_to_prob.R")

      # Load decimal-to-ratio converter
      source("https://raw.githubusercontent.com/Mohamed-Albirair/my-R-functions/refs/heads/main/R/misc/decimal_to_ratio.R")

      # Explore an .RData file
      source("https://raw.githubusercontent.com/Mohamed-Albirair/my-R-functions/refs/heads/main/R/misc/explore_rdata_obj.R")

      # Save/Update an .RData file
      source("https://raw.githubusercontent.com/Mohamed-Albirair/my-R-functions/refs/heads/main/R/misc/save_rdata.R")

} else {
      # `not it`
      source(z$notin)

      # ggplot theme_caviz
      source(z$caviz_theme)

      # Report missingness
      source(z$report_missing)

      # Convert probability to rate
      source(z$prob_to_rate)

      # Convert rate to probability
      source(z$rate_to_prob)

      # Load decimal-to-ratio converter
      source(s$decimal_to_ratio)

      # Explore an .RData file
      source(z$explore_rdata)

      # Save/update an .RData file
      source(z$save_rdata_file)
}
