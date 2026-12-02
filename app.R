library(shiny)

custom_css <- "
  @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&family=Oswald:wght@700&display=swap');

  html {
    scroll-behavior: smooth;
    font-size: 18px;
  }
  body {
    background-color: #ffffff;
    font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    font-size: 1.05rem;
    line-height: 1.6;
    color: #212529;
    padding-bottom: 95px;
    margin: 0;
  }
  h1, h2, h3, h4, h5 {
    font-family: 'Oswald', Impact, 'Arial Narrow', sans-serif;
    letter-spacing: 0.5px;
  }
  .container-fluid {
    padding-left: 0 !important;
    padding-right: 0 !important;
  }
  /* Hide tab navigation bar for hidden tabset */
  .nav-tabs {
    display: none !important;
  }
  /* Full-screen responsive content container */
  .main-content-container {
    width: 92%;
    max-width: 1550px;
    margin: 0 auto;
    padding: 0 15px;
  }
  .hazard-stripe {
    height: 22px;
    background: repeating-linear-gradient(
      -45deg,
      #FFC72C,
      #FFC72C 18px,
      #111111 18px,
      #111111 36px
    );
    width: 100%;
  }
  .hero-banner {
    background-color: #FFFFFF;
    color: #111111;
    padding: 2rem 1.5rem;
    text-align: center;
  }
  .hero-title {
    font-size: 3.5rem;
    font-weight: 700;
    margin-bottom: 0;
    line-height: 1.1;
  }
  .hero-reward {
    color: #111111;
    background-color: #FFC72C;
    display: inline-block;
    padding: 0.25rem 1.5rem;
    border-radius: 6px;
    font-weight: 900;
    font-size: 3rem;
    letter-spacing: 1px;
    margin-top: 0.35rem;
  }
  .hero-subtitle {
    font-size: 1.35rem;
    font-weight: 600;
    margin-top: 0.75rem;
    margin-bottom: 0;
  }
  /* Home Page Location Selection Cards */
  .location-row {
    display: flex;
    flex-wrap: wrap;
    margin-left: -15px;
    margin-right: -15px;
  }
  .location-col {
    display: flex;
    margin-bottom: 1.5rem;
  }
  .location-card {
    border: 2px solid #dee2e6;
    border-top: 7px solid #FFC72C;
    border-radius: 8px;
    background-color: #ffffff;
    box-shadow: 0 2px 8px rgba(0,0,0,0.05);
    transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease;
    width: 100%;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    text-align: center;
    padding: 2.25rem 1.75rem;
  }
  .location-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 20px rgba(0,0,0,0.12);
    border-color: #111111;
  }
  .location-card h3 {
    font-size: 1.85rem;
    font-weight: 700;
    margin-top: 0.5rem;
  }
  .btn-location {
    background-color: #111111;
    color: #FFC72C !important;
    font-weight: 700;
    font-size: 1.05rem;
    border: none;
    border-radius: 6px;
    padding: 0.75rem 1.25rem;
    width: 100%;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    margin-top: 1.25rem;
    transition: background-color 0.2s, color 0.2s;
  }
  .btn-location:hover, .btn-location:focus {
    background-color: #FFC72C;
    color: #111111 !important;
  }
  .btn-back-home {
    background-color: #111111;
    color: #ffffff !important;
    font-weight: 700;
    font-size: 0.95rem;
    border: none;
    border-radius: 5px;
    padding: 0.45rem 0.9rem;
    margin-right: 0.75rem;
  }
  .btn-back-home:hover {
    background-color: #333333;
    color: #FFC72C !important;
  }
  /* Subtle sticky top jump-bar for single-page navigation */
  .jump-nav {
    position: sticky;
    top: 0;
    z-index: 1020;
    background-color: #f8f9fa;
    border-bottom: 1px solid #dee2e6;
    padding: 0.75rem 1rem;
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    align-items: center;
    gap: 0.5rem;
    font-size: 1.05rem;
  }
  .jump-nav a {
    color: #111111;
    font-weight: 700;
    text-decoration: none;
    margin: 0 0.75rem;
    padding: 0.4rem 0.85rem;
    border-radius: 4px;
    transition: background-color 0.2s;
    display: inline-block;
  }
  .jump-nav a:hover {
    background-color: #FFC72C;
  }
  /* Offsets anchor scrolling so sticky jump-nav doesn't cover section titles */
  .page-section {
    scroll-margin-top: 75px;
    padding-top: 2.25rem;
    padding-bottom: 2.25rem;
  }
  .custom-card {
    border: 1px solid #dee2e6;
    border-radius: 8px;
    background-color: #ffffff;
    box-shadow: 0 2px 8px rgba(0,0,0,0.06);
    margin-bottom: 1.5rem;
    overflow: hidden;
  }
  .custom-card-header {
    background-color: #f1f3f5;
    border-bottom: 1px solid #dee2e6;
    padding: 1rem 1.5rem;
  }
  .custom-card-header h4 {
    font-size: 1.5rem;
    margin: 0;
    font-weight: 700;
  }
  .custom-card-body {
    padding: 1.5rem;
    font-size: 1.05rem;
  }
  .custom-card-body h5 {
    font-size: 1.25rem;
    font-weight: 700;
  }
  .custom-card-body li {
    margin-bottom: 0.45rem;
  }
  .tag-instruction-card {
    border-left: 7px solid #FFC72C;
    background-color: #f8f9fa;
  }
  /* Clean native collapsible FAQ styling */
  details.faq-item {
    border: 1px solid #dee2e6;
    border-radius: 6px;
    margin-bottom: 0.9rem;
    background-color: #ffffff;
    overflow: hidden;
  }
  details.faq-item summary {
    padding: 1.15rem 1.5rem;
    font-size: 1.15rem;
    font-weight: 700;
    cursor: pointer;
    background-color: #f8f9fa;
    list-style: none;
    display: flex;
    justify-content: space-between;
    align-items: center;
  }
  details.faq-item summary::-webkit-details-marker {
    display: none;
  }
  details.faq-item summary::after {
    content: '+';
    font-size: 1.5rem;
    font-weight: 700;
    color: #111111;
    margin-left: 1rem;
  }
  details.faq-item[open] summary::after {
    content: '−';
  }
  details.faq-item[open] summary {
    background-color: #fff8e1;
    border-bottom: 1px solid #dee2e6;
  }
  .faq-answer {
    padding: 1.25rem 1.5rem;
    margin: 0;
    font-size: 1.05rem;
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
  .fixed-bottom-banner p {
    margin-bottom: 0;
    font-size: 1rem;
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
    h1("IOWA FISH TAGGING & TELEMETRY", class = "hero-title"),
    tags$a(
      href = "https://docs.google.com/forms/d/e/1FAIpQLSdSgHWrGExy6QXphtUsKPAsAGPwbYWVuD1GUyWoOV39frp3cA/viewform?usp=sharing&ouid=109468086422713473989",
      target = "_blank",
      style = "text-decoration: none; color: inherit; display: inline-block;",
      div(class = "hero-reward", "CLICK HERE TO REPORT A TAGGED FISH")
    ),
    p(
      class = "hero-subtitle",
      "Select the waterbody where you caught your fish to view tag identification and reward details."
    )
  ),
  div(class = "hazard-stripe"),

  
  div(
    class = "main-content-container",
    style = "padding-top: 3rem; padding-bottom: 3rem;",
    div(
      class = "location-row",
      
      # Option 1: Rathbun Lake
      column(
        width = 4,
        class = "location-col",
        div(
          class = "location-card",
          div(
            div(icon("water", class = "fa-3x"), style = "color: #111111; margin-bottom: 0.75rem;"),
            h3("Rathbun Lake"),
            p(
              style = "color: #6c757d;",
              "Caught in or below Rathbun Lake (Chariton River). Eligible for $99 reward on select Hybrid Striped Bass & Paddlefish tags."
            )
          ),
          actionButton("go_rathbun", "Select Rathbun Lake", class = "btn btn-location")
        )
      ),
      
      # Option 2: Big Creek Lake
      column(
        width = 4,
        class = "location-col",
        div(
          class = "location-card",
          div(
            div(icon("fish", class = "fa-3x"), style = "color: #111111; margin-bottom: 0.75rem;"),
            h3("Big Creek Lake"),
            p(
              style = "color: #6c757d;",
              "Caught in or below Big Creek Lake (Polk County). View active tagging studies, eligible species, and reporting instructions."
            )
          ),
          actionButton("go_big_creek", "Select Big Creek Lake", class = "btn btn-location")
        )
      ),
      
      # Option 3: Other Lakes or Rivers
      column(
        width = 4,
        class = "location-col",
        div(
          class = "location-card",
          div(
            div(icon("map-marked-alt", class = "fa-3x"), style = "color: #111111; margin-bottom: 0.75rem;"),
            h3("Other Lakes or Rivers"),
            p(
              style = "color: #6c757d;",
              "Caught a tagged fish elsewhere in Iowa? Click here for reporting information."
            )
          ),
          actionButton("go_other", "Select Other Waters", class = "btn btn-location")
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
    h1("ATTENTION ANGLERS", class = "hero-title"),
    div(class = "hero-reward", "$99 REWARD"),
    p(
      class = "hero-subtitle",
      "For the return of select tags on Hybrid Striped Bass and Paddlefish caught in or below Rathbun Lake."
    )
  ),
  div(class = "hazard-stripe"),
  
  # Sticky Quick-Jump Bar + Back to Home Button
  div(
    class = "jump-nav",
    actionButton("back_home_1", label = tagList(icon("arrow-left"), " Change Location"), class = "btn btn-back-home"),
    tags$a(href = "#tag-info", icon("fish"), " Tag Identification & Reporting"),
    tags$a(href = "#faq-section", icon("question-circle"), " Frequently Asked Questions"),
    tags$a(href = "#history-section", icon("book-open"), " History of the Project")
  ),
  
  div(
    class = "main-content-container",
    
    # SECTION 1: TAG INFORMATION & DIAGRAM
    div(
      id = "tag-info",
      class = "page-section",
      fluidRow(
        column(
          width = 5,
          div(
            class = "custom-card tag-instruction-card",
            div(class = "custom-card-header", h4("How to Claim Your $99 Reward")),
            div(
              class = "custom-card-body",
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
              h5("Eligible External Tags to Look For:"),
              tags$ul(
                style = "margin-bottom: 0;",
                tags$li(strong("Hybrid Striped Bass:"), " Yellow dorsal external tag (near top fin), yellow belly external tag, and/or a metal jaw tag."),
                tags$li(strong("Paddlefish:"), " Yellow belly external tag.")
              )
             
              
            )
          ),
          
          div(
            class = "custom-card",
            div(class = "custom-card-header", h4("How to Report a Tagged Fish")),
            div(
              class = "custom-card-body",
              p(icon("phone"), strong(" Call Iowa DNR:"), " (641)-647-2406"),
              p(icon("envelope"), strong(" Email:"), "fishtags@iastate.edu"),
              p(
                style = "margin-bottom: 0;",
                icon("globe"),
                strong(" Visit: "),
                tags$a(
                  href = "https://docs.google.com/forms/d/e/1FAIpQLSdSgHWrGExy6QXphtUsKPAsAGPwbYWVuD1GUyWoOV39frp3cA/viewform?usp=sharing&ouid=109468086422713473989",
                  target = "_blank",
                  "Tag Reporting Form"
                )
              )
            )
          )
        ),
        
        column(
          width = 7,
          div(
            class = "custom-card",
            div(class = "custom-card-header", h4("Eligible Fish & Tag Locations")),
            div(
              class = "custom-card-body text-center",
              tags$img(
                src = "TD.png",
                class = "img-responsive center-block",
                style = "width: 100%; max-width: 850px; height: auto; border-radius: 6px; margin: 0 auto;",
                alt = "Hybrid Striped Bass and Paddlefish Tag Diagram"
              )
            )
          )
        )
      )
    ),
    
    hr(),
    
    # SECTION 2: FAQ
    div(
      id = "faq-section",
      class = "page-section",
      h2("Frequently Asked Questions", style = "font-size: 2.25rem; font-weight: 700; margin-bottom: 1.25rem;"),
      
      tags$details(
        class = "faq-item",
        open = "open",
        tags$summary("What if I catch a fish with a different type of tag? Or a fish with an internal tag only?"),
        p(class = "faq-answer", "If you catch a fish with a different type of tag, or a fish with an internal tag only, please retain the tag and contact us. We will assess the eligibility for reward on a case-by-case basis.")
      ),
      tags$details(
        class = "faq-item",
        tags$summary("Are Walleye tags eligible for a reward?"),
        p(class = "faq-answer", "Walleye tags are not currently eligible for a cash reward; however, we greatly appreciate it when anglers report or return them. Returned tags allow us to redeploy equipment and gather critical population data, directly helping us manage and improve the Rathbun Lake fishery.")
      ),
      tags$details(
        class = "faq-item",
        tags$summary("What do I do if I catch a tagged fish and want to release it?"),
        p(class = "faq-answer", "Please do NOT cut or pull out the external yellow tags or jaw tag if you are releasing the fish. Simply take a clear photograph showing the fish and the external tag(s), write down the ID number printed on the tag, and contact us via email at fishtags@iastate.edu or call (641)-647-2406.")
      ),
      
      tags$details(
        class = "faq-item",
        tags$summary("What if I harvest the fish? How do I return the internal tag?"),
        p(class = "faq-answer", "If you harvest a tagged Hybrid Striped Bass or Paddlefish, remove the black cylindrical internal transmitter from the body cavity when cleaning the fish (circled in orange on the diagram). Call the Iowa DNR at (641)-647-2406 or email fishtags@iastate.edu to arrange drop-off or mail return so we can process your $99 reward.")
      ),
      
      tags$details(
        class = "faq-item",
        tags$summary("How long does it take to receive my $99 reward?"),
        p(class = "faq-answer", "Once your photo (for released fish) or physical internal transmitter (for harvested fish) is received, reward checks are typically processed and mailed within 3 to 4 weeks.")
      ),
      
      tags$details(
        class = "faq-item",
        tags$summary("What other information do you need about the fish?"),
        p(class = "faq-answer", "We will send you a basic questionnaire that will request the following information: Date of catch, approximate location, species targeted, length (optional), weight (optional), total fish caught, hours fished, number of anglers in group.")
      )
    ),
    
    hr(),
    
    # SECTION 3: PROJECT BACKGROUND
    div(
      id = "history-section",
      class = "page-section",
      h2("Project Information", style = "font-size: 2.25rem; font-weight: 700; margin-bottom: 1rem;"),
      fluidRow(
        column(
          width = 11,
          h4("Collaborative Fisheries Research", style = "font-size: 1.5rem; font-weight: 700; margin-top: 0.5rem;"),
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
    h1("BIG CREEK LAKE ANGLERS", class = "hero-title"),
    div(class = "hero-reward", "TAGGED FISH REPORTING"),
    p(
      class = "hero-subtitle",
      "Report tagged fish caught in or below Big Creek Lake to assist Iowa DNR & Iowa State University research."
    )
  ),
  div(class = "hazard-stripe"),
  
  # Top Bar with Back Button
  div(
    class = "jump-nav",
    actionButton("back_home_2", label = tagList(icon("arrow-left"), " Change Location"), class = "btn btn-back-home"),
    tags$a(href = "#bc-tag-info", icon("fish"), " Tag Reporting"),
    tags$a(href = "#bc-project-info", icon("book-open"), " Big Creek Study Details")
  ),
  
  div(
    class = "main-content-container",
    div(
      id = "bc-tag-info",
      class = "page-section",
      fluidRow(
        column(
          width = 6,
          div(
            class = "custom-card tag-instruction-card",
            div(class = "custom-card-header", h4("Big Creek Lake Tag Instructions")),
            div(
              class = "custom-card-body",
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
              h5("Contact & Reporting:"),
              p(
                style = "margin-bottom: 0;",
                icon("globe"),
                strong(" Visit: "),
                tags$a(
                  href = "https://docs.google.com/forms/d/e/1FAIpQLSdSgHWrGExy6QXphtUsKPAsAGPwbYWVuD1GUyWoOV39frp3cA/viewform?usp=sharing&ouid=109468086422713473989",
                  target = "_blank",
                  "Tag Reporting Form"
                )),
              p(strong("For large internal tags:")),
              p(icon("envelope"), strong(" Email:"), " fishtags@iastate.edu"),
              p(strong("For small internal tags:")),
              p(icon("envelope"), strong(" Email:"), " Madeline.Lewis@dnr.iowa.gov"),
              p(strong("For Muskellunge tag reports:")),
              p(style = "margin-bottom: 0.25rem;", icon("globe"), strong(" Online Portal:")),
              tags$a(
                href = "https://madelinelewis.shinyapps.io/MUE_TagReport/",
                "https://madelinelewis.shinyapps.io/MUE_TagReport/",
                target = "_blank"
              )
            )
          )
        ),
        
        column(
          width = 6,
          div(
            class = "custom-card",
            div(class = "custom-card-header", h4("Big Creek Tag Diagram / Study Species")),
            div(
              class = "custom-card-body text-center",
              tags$img(
                src = "BigCreek.jpg",
                class = "img-responsive center-block",
                style = "width: 100%; max-width: 750px; height: auto; border-radius: 6px; margin: 0 auto;",
                alt = "Walleye Tag Diagram"
              )
            )
          )
        )
      )
    ),
    
    hr(),
    
    div(
      id = "bc-project-info",
      class = "page-section",
      h2("Big Creek Lake Research Overview", style = "font-size: 2.25rem; font-weight: 700; margin-bottom: 1rem;"),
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
    h1("OTHER IOWA LAKES & RIVERS", class = "hero-title"),
    div(class = "hero-reward", "REPORT ANY TAGGED FISH"),
    p(
      class = "hero-subtitle",
      "Caught a tagged fish outside of Rathbun or Big Creek? Your report still matters!"
    )
  ),
  div(class = "hazard-stripe"),
  
  div(
    class = "jump-nav",
    actionButton("back_home_3", label = tagList(icon("arrow-left"), " Change Location"), class = "btn btn-back-home")
  ),
  
  div(
    class = "main-content-container",
    style = "padding-top: 2.25rem; padding-bottom: 2.25rem;",
    fluidRow(
      column(
        width = 7,
        div(
          class = "custom-card tag-instruction-card",
          div(class = "custom-card-header", h4("How to Report Fish From Other Waterbodies")),
          div(
            class = "custom-card-body",
            p("The Iowa DNR and university partners conduct tagging studies across multiple Iowa lakes and rivers."),
            p("If you encounter a tagged fish, look for instructions printed on the tag, or look for signs at the nearest boat ramp."),
            p("If you cannot find return instructions, please contact the Iowa DNR management biologist for your region."),
            h5("Studies may vary in terms of information desired. Generally, the following information is useful to record:", style = "margin-top: 1.25rem;"),
            tags$ul(
              tags$li(strong("Waterbody & Location:"), " River mile, nearest boat ramp, bridge, or GPS coordinates."),
              tags$li(strong("Tag Number(s) & Color:"), " Do not remove external tags if releasing the fish unless instructed to do so."),
              tags$li(strong("Species & Fate:"), " Whether the fish was released or harvested."),
              tags$li(strong("Date of Catch & Length:"), " Approximate total length in inches.")
            )
          )
        )
      ),
      
      column(
        width = 5,
        div(
          class = "custom-card",
          div(class = "custom-card-header", h4("Submit Your Tag Report")),
          div(
            class = "custom-card-body",
            p("Reach out to the Iowa DNR management biologist for the region where the fish was caught. A map and contact information can be found here:"),
            p(
              tags$a(
                href = "https://www.iowadnr.gov/about/fisheries-management",
                "https://www.iowadnr.gov/about/fisheries-management",
                target = "_blank"
              )
            ),
            hr(),
            h5("Why Your Report Matters"),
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
)

# =============================================================================
# MAIN UI SHELL
# =============================================================================
ui <- fluidPage(
  tags$head(
    tags$title("Iowa Fish Tagging & Telemetry"),
    tags$style(HTML(custom_css)),
    tags$script(HTML(scroll_top_js))
  ),
  
  # Persistent hidden tabset (works natively in Shiny 1.6.0 without bslib)
  tabsetPanel(
    id = "main_nav",
    type = "hidden",
    tabPanel("home", home_page_ui),
    tabPanel("rathbun", rathbun_page_ui),
    tabPanel("big-creek", big_creek_page_ui),
    tabPanel("other", other_waters_page_ui)
  ),
  
  # Fixed Bottom Banner (Persistent across all pages)
  div(
    class = "fixed-bottom-banner",
    div(
      class = "main-content-container text-center",
      style = "padding-top: 0.6rem; padding-bottom: 0.6rem;",
      p(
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
    
    updateTabsetPanel(session, "main_nav", selected = route)
    session$sendCustomMessage("scrollTop", list())
  })
}

shinyApp(ui = ui, server = server)
