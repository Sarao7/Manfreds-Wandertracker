#install.packages("usethis")
usethis::create_github_token()  # Öffnet GitHub, wo du ein Token erstellst

gitcreds::gitcreds_set()  # Token einfügen

usethis::create_project("Manfreds Wandertracker.Rproj")  # Oder über RStudio: File → New Project

usethis::use_git()  # Erstellt lokales Git-Repository

usethis::use_github()  # Lädt Projekt auf GitHub hoch
