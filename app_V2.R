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
        width: 300px;
        min-width: 300px;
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
      #bootstrap_btn:focus-visible {
        outline: none !important;
        box-shadow: none !important;
        border: none !important;
        color: #a78bfa !important;
        filter: none !important;
      }

      #bootstrap_btn:disabled,
      #bootstrap_btn[disabled],
      #bootstrap_1000_btn:disabled,
      #bootstrap_1000_btn[disabled] {
        opacity: 0.3 !important;
        cursor: not-allowed !important;
      }

      #bootstrap_1000_btn,
      #bootstrap_1000_btn:focus,
      #bootstrap_1000_btn:active,
      #bootstrap_1000_btn:focus-visible {
        outline: none !important;
        box-shadow: none !important;
        border: none !important;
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
      if (!$('#bootstrap_btn').prop('disabled')) $('#bootstrap_btn').css('opacity', '1');
      if (!$('#bootstrap_1000_btn').prop('disabled')) $('#bootstrap_1000_btn').css('opacity', '1');
    });
    $(document).on('shiny:connected', function() {
      $('#bootstrap_btn').prop('disabled', true).css('opacity', '0.3');
      $('#bootstrap_1000_btn').prop('disabled', true).css('opacity', '0.3');
    });
    $(document).on('click', '#sample_btn', function() {
      $('#bootstrap_btn').prop('disabled', false).css('opacity', '1');
      $('#bootstrap_1000_btn').prop('disabled', false).css('opacity', '1');
    });
  ")),
  
  div(class = "app-wrapper",
      
      # Sidebar
      div(class = "sidebar",
          div(class = "sidebar-title", "Settings"),
          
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
          actionButton("bootstrap_1000_btn", "1000 Bootstrap Samples",
                       class = "sidebar-item active",
                       style = "width: 100%; text-align: left; background: none; border: none;"
          )
      ),
      
      # Main content
      div(class = "main-content",
          div(class = "page-title", "Bootstrap Demonstration"),
          
          div(class = "sections-container",
              
              uiOutput("section1_ui"),
              
              uiOutput("section2_ui"),
              
              uiOutput("section3_ui")
          )
      )
  )
)

server <- function(input, output, session) {
  
  sample_data <- eventReactive(input$sample_btn, {
    runif(n = isolate(input$sample_size), 0, 2 * isolate(input$true_average))
  })
  
  bootstrap_data <- eventReactive(input$bootstrap_btn, {
    req(sample_data())
    indices <- sample(seq_along(sample_data()), size = length(sample_data()), replace = TRUE)
    list(values = sample_data()[indices], indices = indices)
  })
  
  bootstrap_means <- reactiveVal(c())
  bootstrap_active <- reactiveVal(FALSE)
  bootstrap_current_mean <- reactiveVal(NULL)
  histogram_means <- reactiveVal(c())
  single_bootstrap_active <- reactiveVal(FALSE)
  last_bootstrap_indices  <- reactiveVal(NULL)
  
  observeEvent(input$bootstrap_btn, {
    req(sample_data())
    indices <- sample(seq_along(sample_data()), size = length(sample_data()), replace = TRUE)
    new_mean <- mean(sample_data()[indices])
    bootstrap_means(c(bootstrap_means(), new_mean))
    bootstrap_current_mean(round(new_mean, 3))
    bootstrap_active(TRUE)
    last_bootstrap_indices(list(values = sample_data()[indices], indices = indices))
    single_bootstrap_active(TRUE)
  }, ignoreInit = TRUE)
  
  observeEvent(input$bootstrap_1000_btn, {
    req(sample_data())
    new_means <- replicate(1000, {
      mean(sample(sample_data(), size = length(sample_data()), replace = TRUE))
    })
    # store last sample for animation
    last_indices <- sample(seq_along(sample_data()), size = length(sample_data()), replace = TRUE)
    bootstrap_means(c(bootstrap_means(), new_means))
    histogram_means(c(histogram_means(), new_means))
    bootstrap_current_mean(round(mean(sample_data()[last_indices]), 3))
    bootstrap_active(TRUE)
    last_bootstrap_indices(list(values = sample_data()[last_indices], indices = last_indices))
    single_bootstrap_active(TRUE)
  }, ignoreInit = TRUE)
  
  # triggered by JS after animation finishes
  observeEvent(input$animation_done, {
    histogram_means(bootstrap_means())
  })
  
  observeEvent(input$sample_btn, {
    bootstrap_means(c())
    bootstrap_active(FALSE)
    bootstrap_current_mean(NULL)
    histogram_means(c())
    single_bootstrap_active(FALSE)
    last_bootstrap_indices(NULL)
  }, ignoreInit = TRUE)
  
  
  candy_plot <- function(heights, title, animate = FALSE, indices = NULL) {
    renderUI({
      if (animate) {
        req(single_bootstrap_active())
        req(!is.null(heights()))
      }
      req(heights())
      
      h_data <- if (animate) heights()$values else heights()
      idx <- if (animate) heights()$indices else NULL
      n <- length(h_data)
      
      max_val <- 2 * isolate(input$true_average)
      max_px <- 50
      
      carrot_divs <- lapply(seq_along(h_data), function(i) {
        h <- h_data[i]
        px <- max(12, round((h / max_val) * max_px))
        tags$div(
          id = if (animate) paste0("carrot-boot-", i) else paste0("carrot-orig-", i),
          style = paste0(
            "display: flex; flex-direction: column; align-items: center; justify-content: flex-end; gap: 4px;",
            if (animate) " opacity: 0; transition: opacity 0.1s;" else " transition: filter 0.1s;"
          ),
          tags$div(
            style = paste0("font-size: ", px, "px; line-height: 1; filter: drop-shadow(0 2px 4px rgba(0,0,0,0.4));"),
            "🥕"
          ),
          tags$div(
            style = "font-size: 11px; font-weight: bold; color: #e2e8f0;",
            round(h, 2)
          )
        )
      })
      
      tagList(
        tags$div(
          style = "display: flex; flex-wrap: wrap; gap: 10px; align-items: flex-end; padding: 8px 0;",
          carrot_divs
        ),
        if (animate) {
          indices_js <- paste0("[", paste(idx, collapse = ","), "]")
          tags$script(HTML(sprintf("
            (function() {
              var n = %d;
              var indices = %s;
              function revealCarrot(i) {
                if (i > n) {
                  // clear all highlights when done, n = sample size
                  for (var j = 1; j <= %d; j++) {
                    var orig = document.getElementById('carrot-orig-' + j);
                    if (orig) { orig.style.filter = 'none'; orig.style.outline = 'none'; }
                  }
                  var meanEl = document.getElementById('bootstrap-mean');
                  if (meanEl) meanEl.style.opacity = '1';                 
                  Shiny.setInputValue('animation_done', Math.random());
                  return;
                }
                // reveal bootstrap carrot, get carrot is assigned an orig id and boot id
                var boot = document.getElementById('carrot-boot-' + i);
                if (boot) boot.style.opacity = '1';

                // clear previous highlight
                if (i > 1) {
                  var prevOrig = document.getElementById('carrot-orig-' + indices[i-2]);
                  if (prevOrig) prevOrig.style.filter = 'none';
                  if (prevOrig) prevOrig.style.outline = 'none';
                  if (prevOrig) prevOrig.style.borderRadius = '0';
                }

                // highlight source in original
                var origEl = document.getElementById('carrot-orig-' + indices[i-1]);
                if (origEl) origEl.style.filter = 'brightness(2) drop-shadow(0 0 8px white)';
                if (origEl) origEl.style.outline = '2px solid white';
                if (origEl) origEl.style.borderRadius = '6px';

                setTimeout(function() { revealCarrot(i + 1); }, 300);
              }
              setTimeout(function() { revealCarrot(1); }, 50);
            })();
          ", n, indices_js, length(sample_data()))))
        }
      )
    })
  }
  
  
  output$section1_ui <- renderUI({
    if (input$sample_btn == 0) {
      div(class = "section-panel",
          h3("Sample of Carrot Heights"),
          p("Press 'Sample Candies' to generate a sample.")
      )
    } else {
      m <- round(mean(sample_data()), 3)
      div(class = "section-panel",
          h3("Sample of Carrot Heights"),
          tags$p(style = "color: #a78bfa; font-size: 13px; margin-bottom: 12px;",
                 paste0("Sample mean: ", m)
          ),
          uiOutput("sample_plot")
      )
    }
  })
  
  output$section2_ui <- renderUI({
    if (!single_bootstrap_active()) {
      div(class = "section-panel",
          h3("Bootstrap Sample"),
          p("Press '1 Bootstrap Sample of Candies' to sample with replacement from the original.")
      )
    } else {
      m <- bootstrap_current_mean()
      div(class = "section-panel",
          h3("Bootstrap Sample"),
          tags$p(id = "bootstrap-mean",
                 style = "color: #a78bfa; font-size: 13px; margin-bottom: 12px; opacity: 0; transition: opacity 0.5s;",
                 paste0("Bootstrap mean: ", m)
          ),
          uiOutput("bootstrap_plot")
      )
    }
  })
  
  
  
  output$section3_ui <- renderUI({
    if (!bootstrap_active()) {
      div(class = "section-panel",
          h3("Bootstrap Distribution"),
          p("Press 'Bootstrap Sample' to begin building the distribution.")
      )
    } else {
      div(class = "section-panel",
          h3("Bootstrap Distribution"),
          tags$p(style = "color: #a78bfa; font-size: 13px; margin-bottom: 12px;",
                 paste0(length(bootstrap_means()), " bootstrap samples")
          ),
          if (length(histogram_means()) > 0) plotOutput("bootstrap_hist", height = "250px")
      )
    }
  })
  
  output$bootstrap_hist <- renderPlot({
    req(length(bootstrap_means()) > 0)
    means <- histogram_means()
    x_min <- 0
    x_max <- 2 * isolate(input$true_average)
    bin_width <- (x_max - x_min) / 50  # 50 fixed bins across the range
    
    par(bg = "#1a1d27", mar = c(4, 4, 1, 1))
    hist(means,
         col = "#a78bfa",
         border = "#0f1117",
         main = "",
         xlab = "Bootstrap Mean",
         ylab = "Count",
         col.lab = "#94a3b8",
         col.axis = "#94a3b8",
         breaks = seq(x_min, x_max, by = bin_width),
         xlim = c(x_min, x_max)
    )
    abline(v = mean(means), col = "#f87171", lwd = 2, lty = 2)
    abline(v = isolate(input$true_average), col = "#4ade80", lwd = 2, lty = 2)
    legend("topright",
           legend = c("Mean of means", "True average"),
           col = c("#f87171", "#4ade80"),
           lwd = 2, lty = 2,
           text.col = "#94a3b8",
           bg = "#1a1d27",
           border = "#2d3148"
    )
  }, bg = "#1a1d27")

  output$sample_plot <- candy_plot(sample_data, "Original Sample", animate = FALSE)
  output$bootstrap_plot <- candy_plot(last_bootstrap_indices, "Bootstrap Sample", animate = TRUE)
  
}

shinyApp(ui = ui, server = server)