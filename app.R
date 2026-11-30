library(shiny)
library(bslib)

custom_css <- "
  html {
    scroll-behavior: smooth;
  }
  body {
    background-color: #ffffff;
    /* Adds space at the bottom so content isn't covered by the fixed bottom banner */
    padding-bottom: 85px; 
  }
  .hazard-stripe {
    height: 18px;
    background: repeating-linear-gradient(
      -45deg,
      #FFC72C,
      #FFC72C 15px,
      #111111 15px,
      #111111 30px
    );
    width: 100%;
  }
  .hero-banner {
    background-color: #FFFFFF;
    color: #111111;
    padding: 1.75rem 1.5rem;
    text-align: center;
  }
  .hero-reward {
    color: #111111;
    background-color: #FFC72C;
    display: inline-block;
    padding: 0.2rem 1.25rem;
    border-radius: 6px;
    font-weight: 900;
    font-size: 2.5rem;
    letter-spacing: 1px;
    margin-top: 0.25rem;
  }
  /* Home Page Location Selection Cards */
  .location-card {
    border: 2px solid #dee2e6;
    border-top: 6px solid #FFC72C;
    border-radius: 8px;
    transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
    height: 100%;
  }
  .location-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 20px rgba(0,0,0,0.12);
    border-color: #111111;
  }
  .btn-location {
    background-color: #111111;
    color: #FFC72C;
    font-weight: 700;
    border: none;
    padding: 0.65rem 1.25rem;
    width: 100%;
    text-transform: uppercase;
    letter-spacing: 0.5px;
  }
  .btn-location:hover {
    background-color: #FFC72C;
    color: #111111;
  }
  /* Subtle sticky top jump-bar for single-page navigation */
  .jump-nav {
    position: sticky;
    top: 0;
    z-index: 1020;
    background-color: #f8f9fa;
    border-bottom: 1px solid #dee2e6;
    padding: 0.6rem 1rem;
  }
  .jump-nav a {
    color: #111111;
    font-weight: 700;
    text-decoration: none;
    margin: 0 0.75rem;
    padding: 0.35rem 0.75rem;
    border-radius: 4px;
    transition: background-color 0.2s;
  }
  .jump-nav a:hover {
    background-color: #FFC72C;
  }
  /* Offsets anchor scrolling so sticky jump-nav doesn't cover section titles */
  .page-section {
    scroll-margin-top: 65px;
    padding-top: 2rem;
    padding-bottom: 2rem;
  }
  .tag-instruction-card {
    border-left: 6px solid #FFC72C;
    background-color: #f8f9fa;
  }
  .diagram-placeholder {
    border: 2px dashed #adb5bd;
    border-radius: 8px;
    background-color: #f8f9fa;
    min-height: 380px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 2rem;
    color: #495057;
  }
  /* Fixed footer locked to the bottom of the browser window at all times */
  .fixed-bottom-banner {
    position: fixed;
    left: 0;
    bottom: 0;
    width: 100%;
    z-index: 1050;
    background-color: #FFFFFF;
    color: #111111;
    box-shadow: 0 -3px 10px rgba(0, 0, 0, 0.12);
  }
  .fixed-bottom-banner a {
    color: #b38000;
    font-weight: 600;
    text-decoration: none;
  }
  .fixed-bottom-banner a:hover {
    text-decoration: underline;
  }
"

# Helper script to scroll to top when switching views
scroll_top_js <- "
  Shiny.addCustomMessageHandler('scrollTop', function(message) {
    window.scrollTo({ top: 0, behavior: 'instant' });
  });
"

# =============================================================================
# PAGE 1: HOME PAGE (LOCATION SELECTOR)
# =============================================================================
home_page_ui <- tagList(
  div(class = "hazard-stripe"),
  div(
    class = "hero-banner",
    h1("IOWA FISH TAGGING & TELEMETRY", class = "display-5 fw-bold mb-1"),
    div(class = "hero-reward", "REPORT A TAGGED FISH"),
    p(
      class = "lead mt-3 mb-0 fw-semibold",
      "Select the waterbody where you caught your fish to view tag identification and reward details."
    )
  ),
  div(class = "hazard-stripe"),
  
  div(
    class = "container py-5",
    layout_columns(
      col_widths = c(4, 4, 4),
      
      # Option 1: Rathbun Lake
      card(
        class = "location-card",
        card_body(
          class = "d-flex flex-column justify-content-between text-center p-4",
          div(
            div(icon("water", class = "fa-3x mb-3"), style = "color: #111111;"),
            h3("Rathbun Lake", class = "fw-bold"),
            p(
              class = "text-muted",
              "Caught in or below Rathbun Lake (Chariton River). Eligible for $99 reward on select Hybrid Striped Bass & Paddlefish tags."
            )
          ),
          actionButton("go_rathbun", "Select Rathbun Lake", class = "btn btn-location mt-3")
        )
      ),
      
      # Option 2: Big Creek Lake
      card(
        class = "location-card",
        card_body(
          class = "d-flex flex-column justify-content-between text-center p-4",
          div(
            div(icon("fish", class = "fa-3x mb-3"), style = "color: #111111;"),
            h3("Big Creek Lake", class = "fw-bold"),
            p(
              class = "text-muted",
              "Caught in or below Big Creek Lake (Polk County). View active tagging studies, eligible species, and reporting instructions."
            )
          ),
          actionButton("go_big_creek", "Select Big Creek Lake", class = "btn btn-location mt-3")
        )
      ),
      
      # Option 3: Other Lakes or Rivers
      card(
        class = "location-card",
        card_body(
          class = "d-flex flex-column justify-content-between text-center p-4",
          div(
            div(icon("map-marked-alt", class = "fa-3x mb-3"), style = "color: #111111;"),
            h3("Other Lakes or Rivers", class = "fw-bold"),
            p(
              class = "text-muted",
              "Caught a tagged fish elsewhere in Iowa? Click here for reporting information."
            )
          ),
          actionButton("go_other", "Select Other Waters", class = "btn btn-location mt-3")
        )
      )
    )
  )
)

# =============================================================================
# PAGE 2: RATHBUN LAKE PAGE
# =============================================================================
rathbun_page_ui <- tagList(
  div(class = "hazard-stripe"),
  div(
    class = "hero-banner",
    h1("ATTENTION ANGLERS", class = "display-5 fw-bold mb-0"),
    div(class = "hero-reward", "$99 REWARD"),
    p(
      class = "lead mt-2 mb-0 fw-semibold",
      "For the return of select tags on Hybrid Striped Bass and Paddlefish caught in or below Rathbun Lake."
    )
  ),
  div(class = "hazard-stripe"),
  
  # Sticky Quick-Jump Bar + Back to Home Button
  div(
    class = "jump-nav d-flex flex-wrap justify-content-center align-items-center gap-2",
    actionButton("back_home_1", label = tagList(icon("arrow-left"), " Change Location"), class = "btn btn-sm btn-dark fw-bold me-2"),
    tags$a(href = "#tag-info", icon("fish"), " Tag Identification & Reporting"),
    tags$a(href = "#faq-section", icon("question-circle"), " Frequently Asked Questions"),
    tags$a(href = "#history-section", icon("book-open"), " History of the Project")
  ),
  
  div(
    class = "container",
    
    # SECTION 1: TAG INFORMATION & DIAGRAM
    div(
      id = "tag-info",
      class = "page-section",
      layout_columns(
        col_widths = c(5, 7),
        
        div(
          card(
            class = "tag-instruction-card mb-3",
            card_header(h4("How to Claim Your $99 Reward", class = "mb-0 fw-bold")),
            card_body(
              p(
                strong("If harvested:"),
                " You must physically return the ",
                span("large internal acoustic tag", style = "color: #d9534f; font-weight: bold;"),
                " (located inside the belly cavity, circled in orange on the diagram). For drop-off locations or mail-in instructions, please use the contact information below."
              ),
              p(
                strong("If released:"),
                " Leave all tags attached! Provide a clear photo of the fish with the external tags visible, and report the ID numbers printed on the tags."
              ),
              hr(),
              h5("Eligible External Tags to Look For:", class = "fw-bold"),
              tags$ul(
                class = "mb-0",
                tags$li(strong("Hybrid Striped Bass:"), " Yellow dorsal external tag (near top fin), yellow belly external tag, and/or a metal jaw tag."),
                tags$li(strong("Paddlefish:"), " Yellow belly external tag.")
              )
            )
          ),
          
          card(
            card_header(h4("How to Report a Tagged Fish", class = "mb-0 fw-bold")),
            card_body(
              p(icon("phone"), strong(" Call Iowa DNR:"), " (641)-647-2406"),
              p(icon("envelope"), strong(" Email:"), " fishtags@iastate.edu"),
              p(class = "mb-0", icon("globe"), strong(" Visit:"), " https://tagreturns.nrem.iastate.edu/")
            )
          )
        ),
        
        card(
          card_header(h4("Eligible Fish & Tag Locations", class = "mb-0 fw-bold")),
          card_body(
            tags$img(
              src = "TD.png",
              class = "img-fluid rounded mx-auto d-block",
              alt = "Hybrid Striped Bass and Paddlefish Tag Diagram"
            )
          )
        )
      )
    ),
    
    hr(class = "my-2"),
    
    # SECTION 2: FAQ
    div(
      id = "faq-section",
      class = "page-section",
      h2("Frequently Asked Questions", class = "fw-bold mb-2"),
      
      accordion(
        id = "faq_accordion",
        open = c("faq1"),
        
        accordion_panel(
          value = "faq1",
          title = "What if I catch a fish with a different type of tag? Or a fish with an internal tag only?",
          p("If you catch a fish with a different type of tag, or a fish with an internal tag only, please retain the tag and contact us. We will assess the eligibility for reward on a case-by-case basis.")
        ),
        
        accordion_panel(
          value = "faq2",
          title = "What do I do if I catch a tagged fish and want to release it?",
          p("Please do NOT cut or pull out the external yellow tags or jaw tag if you are releasing the fish. Simply take a clear photograph showing the fish and the external tag(s), write down the ID number printed on the tag, and contact us via email at fishtags@iastate.edu or call (641)-647-2406.")
        ),
        
        accordion_panel(
          value = "faq3",
          title = "What if I harvest the fish? How do I return the internal tag?",
          p("If you harvest a tagged Hybrid Striped Bass or Paddlefish, remove the black cylindrical internal transmitter from the body cavity when cleaning the fish (circled in orange on the diagram). Call the Iowa DNR at (641)-647-2406 or email fishtags@iastate.edu to arrange drop-off or mail return so we can process your $99 reward.")
        ),
        
        accordion_panel(
          value = "faq5",
          title = "How long does it take to receive my $99 reward?",
          p("Once your photo (for released fish) or physical internal transmitter (for harvested fish) is received, reward checks are typically processed and mailed within 3 to 4 weeks.")
        ),
        
        accordion_panel(
          value = "faq6",
          title = "What other information do you need about the fish?",
          p("We will send you a basic questionnaire that will request the following information: Date of catch, approximate location, species targeted, length (optional), weight (optional), total fish caught, hours fished, number of anglers in group.")
        )
      )
    ),
    
    hr(class = "my-2"),
    
    # SECTION 3: PROJECT BACKGROUND
    div(
      id = "history-section",
      class = "page-section",
      h2("Project Information", class = "fw-bold mb-3"),
      layout_columns(
        col_widths = c(11, 1),
        div(
          h4("Collaborative Fisheries Research", class = "fw-bold mt-2"),
          p("This telemetry and tagging initiative is a joint partnership between the ", strong("Iowa Department of Natural Resources (Iowa DNR)"), " and the ", strong("Department of Natural Resource Ecology and Management (NREM) at Iowa State University"), "."),
          p("Hybrid Striped Bass (Wipers) and Paddlefish are two important sportfish in Iowa. This project aims to better understand the movement and habitat use of both species, as well as their natural mortality and harvest rates. All of this information will be used to develop management plans to maintain these fisheries in a sustainable manner.")
        )
      )
    )
  )
)

# =============================================================================
# PAGE 3: BIG CREEK LAKE PAGE
# =============================================================================
big_creek_page_ui <- tagList(
  div(class = "hazard-stripe"),
  div(
    class = "hero-banner",
    h1("BIG CREEK LAKE ANGLERS", class = "display-5 fw-bold mb-0"),
    div(class = "hero-reward", "TAGGED FISH REPORTING"),
    p(
      class = "lead mt-2 mb-0 fw-semibold",
      "Report tagged fish caught in or below Big Creek Lake to assist Iowa DNR & Iowa State University research."
    )
  ),
  div(class = "hazard-stripe"),
  
  # Top Bar with Back Button
  div(
    class = "jump-nav d-flex flex-wrap justify-content-center align-items-center gap-2",
    actionButton("back_home_2", label = tagList(icon("arrow-left"), " Change Location"), class = "btn btn-sm btn-dark fw-bold me-2"),
    tags$a(href = "#bc-tag-info", icon("fish"), " Tag Reporting"),
    tags$a(href = "#bc-project-info", icon("book-open"), " Big Creek Study Details")
  ),
  
  div(
    class = "container",
    div(
      id = "bc-tag-info",
      class = "page-section",
      layout_columns(
        col_widths = c(6, 6),
        
        card(
          class = "tag-instruction-card",
          card_header(h4("Big Creek Lake Tag Instructions", class = "mb-0 fw-bold")),
          card_body(
            p(
              strong("If you encounter a fish with a large internal tag (shown in diagram):"),
              " Please retain any internal transmitters found inside the fish and contact Iowa State University NREM for return instructions."
            ),
            p(
              strong("If you encounter a Walleye or Muskellunge with a small internal tag (~1.2 inches or less):"),
              " You may contact the Iowa DNR for information on the fish and it's tagging history."
            ),
            hr(),
            p("Please note that there is no monetary reward for the return of tagged fish in Big Creek Lake. However, your tag returns are greatly appreciated and provide us with valuable information that we can use to improve the fishery. We can also provide you with information on the fish that you caught, such as it’s tagging history."),
            hr(),
            h5("Contact & Reporting:", class = "fw-bold"),
            p(strong("For large internal tags:")),
            p(icon("envelope"), strong(" Email:"), " fishtags@iastate.edu"),
            p(strong("For small internal tags:")),
            p(icon("envelope"), strong(" Email:"), " Madeline.Lewis@dnr.iowa.gov"),
            p(strong("For Muskellunge tag reports:")),
            p(class = "mb-0", icon("globe"), strong(" Online Portal:")),
            tags$a(
              href = "https://madelinelewis.shinyapps.io/MUE_TagReport/",
              "https://madelinelewis.shinyapps.io/MUE_TagReport/",
              target = "_blank"
            )
          )
        ),
        
        card(
          card_header(h4("Big Creek Tag Diagram / Study Species", class = "mb-0 fw-bold")),
          card_body(
            tags$img(
              src = "BigCreek.jpg",
              class = "img-fluid rounded mx-auto d-block",
              alt = "Walleye Tag Diagram"
            )
          )
        )
      )
    ),
    
    hr(class = "my-2"),
    
    div(
      id = "bc-project-info",
      class = "page-section",
      h2("Big Creek Lake Research Overview", class = "fw-bold mb-3"),
      p("The goal of this project is to better understand oxygen and temperature dynamics in Iowa reservoirs. In Big Creek Lake, there are eight species, consisting of channel catfish, common carp, freshwater drum, largemouth bass, muskellunge, river carpsucker, walleye, and wiper, tagged with specialized tags that will allow us to track fish habitat usage over time. These tagged fish are combined with buoyed receivers throughout Big Creek Lake that will detect each tagged fish's movement. This project will help improve lake restoration efforts and management going forward.")
    )
  )
)

# =============================================================================
# PAGE 4: OTHER LAKES OR RIVERS PAGE
# =============================================================================
other_waters_page_ui <- tagList(
  div(class = "hazard-stripe"),
  div(
    class = "hero-banner",
    h1("OTHER IOWA LAKES & RIVERS", class = "display-5 fw-bold mb-0"),
    div(class = "hero-reward", "REPORT ANY TAGGED FISH"),
    p(
      class = "lead mt-2 mb-0 fw-semibold",
      "Caught a tagged fish outside of Rathbun or Big Creek? Your report still matters!"
    )
  ),
  div(class = "hazard-stripe"),
  
  div(
    class = "jump-nav d-flex justify-content-center align-items-center",
    actionButton("back_home_3", label = tagList(icon("arrow-left"), " Change Location"), class = "btn btn-sm btn-dark fw-bold")
  ),
  
  div(
    class = "container py-4",
    layout_columns(
      col_widths = c(7, 5),
      
      card(
        class = "tag-instruction-card",
        card_header(h4("How to Report Fish From Other Waterbodies", class = "mb-0 fw-bold")),
        card_body(
          p("The Iowa DNR and university partners conduct tagging studies across multiple Iowa lakes and rivers."),
          p("If you encounter a tagged fish, look for instructions printed on the tag, or look for signs at the nearest boat ramp."),
          p("If you cannot find return instructions, please contact the Iowa DNR management biologist for your region."),
          h5("Studies may vary in terms of information desired. Generally, the following information is useful to record:", class = "fw-bold mt-3"),
          tags$ul(
            tags$li(strong("Waterbody & Location:"), " River mile, nearest boat ramp, bridge, or GPS coordinates."),
            tags$li(strong("Tag Number(s) & Color:"), " Do not remove external tags if releasing the fish unless instructed to do so."),
            tags$li(strong("Species & Fate:"), " Whether the fish was released or harvested."),
            tags$li(strong("Date of Catch & Length:"), " Approximate total length in inches.")
          )
        )
      ),
      
      card(
        card_header(h4("Submit Your Tag Report", class = "mb-0 fw-bold")),
        card_body(
          p("Reach out to the Iowa DNR management biologist for the region where the fish was caught. A map and contact information can be found here:"),
          p(
            tags$a(
              href = "https://www.iowadnr.gov/about/fisheries-management",
              "https://www.iowadnr.gov/about/fisheries-management",
              target = "_blank"
            )
          ),
          hr(),
          h5("Why Your Report Matters", class = "fw-bold"),
          p("Every tagged fish you catch—whether you release it or keep it—holds a critical piece of the puzzle for managing Iowa’s lakes and rivers. When you report a tag, you act as eyes on the water for fisheries biologists, providing real-world data that surveys alone cannot capture."),
          tags$ul(
            tags$li(strong("Tracking survival:"), " Helps us estimate survival rates over time."),
            tags$li(strong("Measuring harvest:"), " Reveals fishing pressure and harvest rates, helping to set fair, sustainable bag and length limits."),
            tags$li(strong("Monitoring growth:"), " Compares your catch's size against its tagging measurements to track growth rates."),
            tags$li(strong("Mapping movement:"), " Pinpoints seasonal migration routes, spawning areas, and preferred habitats.")
          )
        )
      )
    )
  )
)

# =============================================================================
# MAIN UI SHELL
# =============================================================================
ui <- page_fluid(
  theme = bs_theme(
    version = 5,
    bootswatch = "flatly",
    primary = "#111111",
    secondary = "#FFC72C",
    base_font = font_google("Inter"),
    heading_font = font_google("Oswald")
  ),
  title = "Iowa Fish Tagging & Telemetry",
  class = "p-0",
  tags$head(
    tags$style(HTML(custom_css)),
    tags$script(HTML(scroll_top_js))
  ),
  
  # Persistent hidden tabset (prevents DOM teardown/flicker & button rebinding)
  navset_hidden(
    id = "main_nav",
    nav_panel_hidden("home", home_page_ui),
    nav_panel_hidden("rathbun", rathbun_page_ui),
    nav_panel_hidden("big-creek", big_creek_page_ui),
    nav_panel_hidden("other", other_waters_page_ui)
  ),
  
  # Fixed Bottom Banner (Persistent across all pages)
  div(
    class = "fixed-bottom-banner",
    div(
      class = "container py-2 text-center",
      p(
        class = "mb-0 small",
        strong("Iowa State University NREM & Iowa DNR")
      )
    ),
    div(class = "hazard-stripe")
  )
)

# =============================================================================
# SERVER LOGIC
# =============================================================================
server <- function(input, output, session) {
  valid_routes <- c("home", "rathbun", "big-creek", "other")
  
  # Push a new URL hash onto browser history when a button is clicked
  navigate_to <- function(route) {
    target_hash <- if (route == "home") "#" else paste0("#", route)
    if (getUrlHash() != target_hash) {
      updateQueryString(target_hash, mode = "push")
    }
  }
  
  # Location selection button observers
  observeEvent(input$go_rathbun,   navigate_to("rathbun"))
  observeEvent(input$go_big_creek, navigate_to("big-creek"))
  observeEvent(input$go_other,     navigate_to("other"))
  
  # Back to Home button observers
  observeEvent(input$back_home_1,  navigate_to("home"))
  observeEvent(input$back_home_2,  navigate_to("home"))
  observeEvent(input$back_home_3,  navigate_to("home"))
  
  # Single source of truth: reacts to button clicks, browser Back/Forward, and direct URLs
  observeEvent(getUrlHash(), {
    raw <- sub("^#", "", getUrlHash())
    
    # Ignore in-page section anchors (#tag-info, #faq-section, etc.) so they scroll normally
    route <- if (!nzchar(raw)) {
      "home"
    } else if (raw %in% valid_routes) {
      raw
    } else {
      return()
    }
    
    nav_select("main_nav", selected = route)
    session$sendCustomMessage("scrollTop", list())
  })
}

shinyApp(ui = ui, server = server)

shinyApp(ui = ui, server = server)
