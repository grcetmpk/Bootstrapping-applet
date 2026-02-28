library(shiny)

ui <- fluidPage(
  tags$head(
    tags$style(HTML("
      /* Base styles */
      body {
        background-color: #0f1117;
        color: #e2e8f0;
        font-family: 'Georgia', serif;
        margin: 0;
      }

      /* App wrapper */
      .app-wrapper {
        display: flex;
        min-height: 100vh;
      }

      /* Sidebar */
      .sidebar {
        width: 240px;
        min-width: 240px;
        background-color: #1a1d27;
        border-right: 1px solid #2d3148;
        padding: 24px 16px;
        display: block;
        position: sticky;
        top: 0;
        height: 100vh;
        align-self: flex-start;
      }

      .sidebar-title {
        font-size: 18px;
        font-weight: bold;
        color: #a78bfa;
        margin-bottom: 20px;
        letter-spacing: 0.05em;
        text-transform: uppercase;
      }

      .sidebar-controls {
        padding: 8px 4px;
        margin-bottom: 8px;
        width: 100%;
        display: block;
      }

      .sidebar-controls .form-group {
        margin-bottom: 16px;
      }

      .sidebar-controls label {
        color: #94a3b8;
        font-size: 12px;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        margin-bottom: 6px;
        display: block;
      }

      .sidebar-controls .irs--shiny .irs-bar,
      .sidebar-controls .irs--shiny .irs-single {
        background: #a78bfa;
        border-color: #a78bfa;
      }

      .sidebar-controls .irs--shiny .irs-handle {
        border-color: #a78bfa;
      }

      .sidebar-divider {
        border-top: 1px solid #2d3148;
        margin: 8px 0 16px 0;
      }

      #sample_btn,
      #sample_btn:focus,
      #sample_btn:active,
      #sample_btn:focus-visible,
      #sample_btn:disabled,
      #sample_btn[disabled],
      #bootstrap_btn,
      #bootstrap_btn:focus,
      #bootstrap_btn:active,
      #bootstrap_btn:focus-visible,
      #bootstrap_btn:disabled,
      #bootstrap_btn[disabled] {
        outline: none !important;
        box-shadow: none !important;
        border: none !important;
        opacity: 1 !important;
        color: #a78bfa !important;
        filter: none !important;
      }

      .sidebar-item {
        padding: 10px 14px;
        border-radius: 6px;
        cursor: pointer;
        color: #94a3b8;
        font-size: 14px;
        transition: background 0.2s, color 0.2s;
      }

      .sidebar-item:hover {
        background-color: #2d3148;
        color: #e2e8f0;
      }

      .sidebar-item.active {
        background-color: #2d3148;
        color: #a78bfa;
        font-weight: bold;
      }

      /* Main content */
      .main-content {
        flex: 1;
        padding: 24px;
        display: flex;
        flex-direction: column;
        gap: 20px;
      }

      /* Three vertical sections */
      .sections-container {
        display: flex;
        flex-direction: column;
        gap: 20px;
      }

      .section-panel {
        background-color: #1a1d27;
        border: 1px solid #2d3148;
        border-radius: 10px;
        padding: 24px;
      }

      .section-panel h3 {
        margin-top: 0;
        font-size: 16px;
        font-weight: bold;
        color: #a78bfa;
        letter-spacing: 0.04em;
        text-transform: uppercase;
        border-bottom: 1px solid #2d3148;
        padding-bottom: 10px;
        margin-bottom: 16px;
      }

      .section-panel p {
        color: #94a3b8;
        font-size: 14px;
        line-height: 1.6;
        margin: 0;
      }

      /* Page title */
      .page-title {
        font-size: 22px;
        font-weight: bold;
        color: #e2e8f0;
        margin-bottom: 4px;
      }

      .page-subtitle {
        color: #64748b;
        font-size: 13px;
        margin-bottom: 4px;
      }
    "))
  ),
  
  tags$script(HTML("
    $(document).on('shiny:busy shiny:idle', function() {
      $('#sample_btn').css('opacity', '1');
      $('#bootstrap_btn').css('opacity', '1');
    });
  ")),
  
  div(class = "app-wrapper",
      
      # Sidebar
      div(class = "sidebar",
          div(class = "sidebar-title", "My App"),
          
          div(class = "sidebar-controls",
              sliderInput("sample_size", "Sample Size",
                          min = 10, max = 100, value = 50, step = 1
              ),
              sliderInput("true_average", "True Average",
                          min = 0, max = 25, value = 10, step = 0.1
              )
          ),
          
          tags$div(style = "clear: both;"),
          div(class = "sidebar-divider"),
          
          actionButton("sample_btn", "Sample Candies",
                       class = "sidebar-item active",
                       style = "width: 100%; text-align: left; background: none; border: none;"
          ),
          actionButton("bootstrap_btn", "1 Bootstrap Sample of Candies",
                       class = "sidebar-item active",
                       style = "width: 100%; text-align: left; background: none; border: none;"
          ),
          div(class = "sidebar-item", "Reports"),
          div(class = "sidebar-item", "Settings")
      ),
      
      # Main content
      div(class = "main-content",
          div(class = "page-title", "Dashboard"),
          
          div(class = "sections-container",
              
              uiOutput("section1_ui"),
              
              uiOutput("section2_ui"),
              
              div(class = "section-panel",
                  h3("Section Three"),
                  p("This is the third section. Add your content here.")
              )
          )
      )
  )
)

server <- function(input, output, session) {
  
  sample_data <- eventReactive(input$sample_btn, {
    runif(n = input$sample_size, 0, 2 * input$true_average)
  })
  
  bootstrap_data <- eventReactive(input$bootstrap_btn, {
    req(sample_data())
    sample(sample_data(), size = length(sample_data()), replace = TRUE)
  })
  
  # fixed palette of 100 colors mapped to value range [0, max_val]
  # so the same value always gets the same color in both plots
  candy_plot <- function(heights, title, color_mode = "position") {
    renderPlot({
      req(heights())
      h_data <- heights()
      n <- length(h_data)
      scale <- 10000
      row_height <- 25 * scale + 50
      n_rows <- ceiling(n / 20)
      
      palette <- colorRampPalette(c("#f87171", "#fb923c", "#facc15", "#4ade80", "#60a5fa", "#c084fc", "#f472b6"))(100)
      candy_colors <- if (color_mode == "position") {
        # gradient across positions 1..n
        colorRampPalette(c("#f87171", "#fb923c", "#facc15", "#4ade80", "#60a5fa", "#c084fc", "#f472b6"))(n)
      } else {
        # map value to color based on [0, max_val]
        max_val <- 2 * input$true_average
        palette[pmax(1, pmin(100, round((h_data / max_val) * 99) + 1))]
      }
      
      per_row <- 20
      
      par(bg = "#1a1d27", mar = c(0.5, 0.5, 2, 0.5))
      plot(NULL,
           xlim = c(0, per_row),
           ylim = c(0, n_rows * row_height + 20),
           xlab = "", ylab = "",
           main = paste(title, "—", n, "candies"),
           col.main = "#e2e8f0",
           axes = FALSE, xaxs = "i", yaxs = "i")
      
      candy_w <- 0.3
      
      for (i in seq_along(h_data)) {
        h <- h_data[i]
        hs <- h * scale
        col <- candy_colors[i]
        
        row <- floor((i - 1) / per_row)
        col_pos <- ((i - 1) %% per_row) + 0.5
        y_base <- (n_rows - 1 - row) * row_height + 1
        
        rect(col_pos - candy_w, y_base, col_pos + candy_w, y_base + hs, col = col, border = NA)
        rect(col_pos - candy_w, y_base + hs - scale, col_pos + candy_w, y_base + hs,
             col = adjustcolor(col, red.f = 0.75, green.f = 0.75, blue.f = 0.75), border = NA)
        rect(col_pos - candy_w + 0.04, y_base + hs * 0.2, col_pos - candy_w + 0.12, y_base + hs * 0.75,
             col = adjustcolor("white", alpha.f = 0.25), border = NA)
        text(col_pos, y_base + hs + 10, labels = round(h, 2), col = "#e2e8f0", cex = 0.75, font = 2)
      }
    }, height = function() {
      req(heights())
      n_rows <- ceiling(length(heights()) / 20)
      n_rows * 16 * 6
    }, bg = "#1a1d27")
  }
  
  output$section1_ui <- renderUI({
    if (input$sample_btn == 0) {
      div(class = "section-panel",
          h3("Sample of Candy Heights"),
          p("Press 'Sample Candies' to generate a sample.")
      )
    } else {
      n_rows <- ceiling(length(sample_data()) / 20)
      plot_height <- n_rows * 16 * 6
      div(class = "section-panel",
          h3("Sample of Candy Heights"),
          plotOutput("sample_plot", height = paste0(plot_height, "px"))
      )
    }
  })
  
  output$section2_ui <- renderUI({
    if (input$bootstrap_btn == 0) {
      div(class = "section-panel",
          h3("Bootstrap Sample"),
          p("Press '1 Bootstrap Sample of Candies' to sample with replacement from the original.")
      )
    } else {
      n_rows <- ceiling(length(bootstrap_data()) / 20)
      plot_height <- n_rows * 16 * 6
      div(class = "section-panel",
          h3("Bootstrap Sample"),
          plotOutput("bootstrap_plot", height = paste0(plot_height, "px"))
      )
    }
  })
  
  output$sample_plot <- candy_plot(sample_data, "Original Sample", color_mode = "position")
  output$bootstrap_plot <- candy_plot(bootstrap_data, "Bootstrap Sample", color_mode = "value")
  
}

shinyApp(ui = ui, server = server)