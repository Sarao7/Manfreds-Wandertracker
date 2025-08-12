# Notwendige Pakete
#install.packages(c("leaflet", "shiny", "shinyWidgets", "exifr"))
library(leaflet)
library(shiny)
library(shinyWidgets)

# Beispiel-Datenrahmen für gespeicherte Wanderungen
wanderungen <- data.frame(
  name = character(0),
  lat = numeric(0),
  lng = numeric(0),
  hoehenmeter = numeric(0),
  dauer = character(0),
  bild_pfad = character(0)
)

# Karte initialisieren (Zentriert auf die Alpen)
karte <- leaflet() %>% 
  addTiles() %>% 
  setView(lng = 10.5, lat = 46.8, zoom = 7)

ui <- fluidPage(
  titlePanel("Wanderungen in den Alpen"),
  sidebarLayout(
    sidebarPanel(
      textInput("name", "Name der Wanderung"),
      numericInput("hoehenmeter", "Höhenmeter (m)", value = 0),
      textInput("dauer", "Dauer (z.B. '4h 30min')"),
      fileInput("bild", "Bild hochladen", accept = "image/jpeg"),
      actionButton("hinzufuegen", "Zur Karte hinzufügen")
    ),
    mainPanel(leafletOutput("karte"))
  )
)

server <- function(input, output) {
  output$karte <- renderLeaflet({ karte })
  
  observeEvent(input$hinzufuegen, {
    # Neuen Eintrag erstellen
    neue_wanderung <- data.frame(
      name = input$name,
      lat = input$karte_click$lat,  # Koordinaten per Klick auswählen
      lng = input$karte_click$lng,
      hoehenmeter = input$hoehenmeter,
      dauer = input$dauer,
      bild_pfad = input$bild$datapath  # Temporärer Pfad des hochgeladenen Bildes
    )
    
    # Pin zur Karte hinzufügen
    leafletProxy("karte") %>% 
      addMarkers(
        lng = neue_wanderung$lng, 
        lat = neue_wanderung$lat,
        popup = paste0(
          "<b>", neue_wanderung$name, "</b><br>",
          "Höhenmeter: ", neue_wanderung$hoehenmeter, " m<br>",
          "Dauer: ", neue_wanderung$dauer, "<br>",
          "<img src='", neue_wanderung$bild_pfad, "' width='200'>"
        )
      )
  })
}

shinyApp(ui, server)