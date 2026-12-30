
source("R/library.R")

teenmh <- read.csv(here::here(s$data_dir, s$teenmh_loc))

#
base::plot(x = teenmh$daily_social_media_hours, y = teenmh$sleep_hours)

teenmh %>%
      ggplot(data    = .,
             mapping = aes(x   = screen_time_before_sleep,
                           y   = academic_performance,
                           col = platform_usage)) +
      # facet_wrap(. ~ social_interaction_level) +
      facet_grid(platform_usage ~ social_interaction_level) +
      geom_point() +
      theme_caviz


hf <- read.csv(here::here(s$data_dir, s$hf_loc))

hf %>%
      mutate(readmitted_30d = as.character(readmitted_30d)) %>%
      ggplot(data    = .,
             mapping = aes(x   = income_level,
                           y   = distance_to_hospital_km,
                           col = readmitted_30d)) +
      # facet_wrap(. ~ social_interaction_level) +
      geom_point(alpha    = 0.3,
                 position = position_jitter(width = 0.5)) +
      facet_grid(beta_blocker ~ gender) +
      theme_caviz
