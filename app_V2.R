library(shiny)

ui <- fluidPage(
  tags$head(
    tags$style(HTML("
      /* Base styles */
      body {
        background-color: #f5f0e8;
        color: #2d2a24;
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
        width: 250px;
        min-width: 200px;
        background-color: #ede8de;
        border-right: 1px solid #d4cdbf;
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
        color: #7c5cbf;
        margin-bottom: 20px;
        letter-spacing: 0.05em;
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
        color: #6b6459;
        font-size: 12px;
        letter-spacing: 0.05em;
        margin-bottom: 6px;
        display: block;
      }

      .sidebar-controls .irs--shiny .irs-bar,
      .sidebar-controls .irs--shiny .irs-single {
        background: #7c5cbf;
        border-color: #7c5cbf;
      }

      .sidebar-controls .irs--shiny .irs-handle {
        border-color: #7c5cbf;
      }

      .sidebar-divider {
        border-top: 1px solid #d4cdbf;
        margin: 8px 0 16px 0;
      }
      
      .irs-grid {
        display: none !important;
      }
      

      #sample_btn,
      #sample_btn:focus,
      #sample_btn:active,
      #sample_btn:focus-visible,
      #bootstrap_btn,
      #bootstrap_btn:focus,
      #bootstrap_btn:active,
      #bootstrap_btn:focus-visible {
        outline: none !important;
        box-shadow: none !important;
        color: #7c5cbf !important;
        filter: none !important;
      }


      #sample_btn:disabled,
      #sample_btn[disabled],
      #bootstrap_btn:disabled,
      #bootstrap_btn[disabled],
      #bootstrap_1000_btn:disabled,
      #bootstrap_1000_btn[disabled] {
        opacity: 0.3 !important;
        cursor: not-allowed !important;
      }

      #reset_btn,
      #reset_btn:focus,
      #reset_btn:active,
      #reset_btn:focus-visible {
        outline: none !important;
        box-shadow: none !important;
        color: #c0392b !important;
        filter: none !important;
      }

      #bootstrap_1000_btn,
      #bootstrap_1000_btn:focus,
      #bootstrap_1000_btn:active,
      #bootstrap_1000_btn:focus-visible {
        outline: none !important;
        box-shadow: none !important;
        color: #7c5cbf !important;
        filter: none !important;
      }

      .sidebar-item {
        padding: 10px 14px;
        border-radius: 6px;
        cursor: pointer;
        color: #6b6459;
        font-size: 14px;
        transition: background 0.2s, color 0.2s;
      }

      .sidebar-item:hover {
        background-color: #d4cdbf;
        color: #2d2a24;
      }

      .sidebar-item.active {
        background-color: #d4cdbf;
        color: #7c5cbf;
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

      .sections-container {
        display: flex;
        flex-direction: column;
        gap: 20px;
      }

      .section-panel {
        background-color: #ede8de;
        border: 1px solid #d4cdbf;
        border-radius: 10px;
        padding: 24px;
      }

      .section-panel h3 {
        margin-top: 0;
        font-size: 16px;
        font-weight: bold;
        color: #7c5cbf;
        letter-spacing: 0.04em;
        border-bottom: 1px solid #d4cdbf;
        padding-bottom: 10px;
        margin-bottom: 16px;
      }

      .section-panel p {
        color: #6b6459;
        font-size: 14px;
        line-height: 1.6;
        margin: 0;
      }

      .page-title {
        font-size: 22px;
        font-weight: bold;
        color: #2d2a24;
        margin-bottom: 4px;
      }

      .page-subtitle {
        color: #6b6459;
        font-size: 13px;
        margin-bottom: 4px;
      }

      .sidebar .radio-inline {
        color: #6b6459;
        font-size: 13px;
      }
      
      .info-panel {
        position: fixed;
        top: 50%;
        left: 60%;
        transform: translate(-50%, -50%);
        width: 350px;
        max-height: 80vh;
        background-color: #ede8de;
        border: 1px solid #d4cdbf;
        border-radius: 10px;
        padding: 24px;
        overflow: auto;
        resize: both;
        min-width: 250px;
        min-height: 150px;
        z-index: 1000;
        display: none;
        box-shadow: 0 8px 32px rgba(0,0,0,0.18);
        cursor: default;
      }
      .info-panel.open {
        display: block;
      }
      .info-panel h3 {
        margin-top: 0;
        color: #7c5cbf;
        font-size: 16px;
        letter-spacing: 0.04em;
        border-bottom: 1px solid #d4cdbf;
        padding-bottom: 10px;
        margin-bottom: 16px;
        cursor: grab;
      }
      .info-panel p {
        color: #6b6459;
        font-size: 13px;
        line-height: 1.7;
        margin-bottom: 12px;
      }
      .info-close {
        position: absolute;
        top: 12px;
        right: 16px;
        cursor: pointer;
        color: #6b6459;
        font-size: 18px;
        line-height: 1;
      }
      .info-close:hover {
        color: #2d2a24;
      }
      
    "))
  ),
  
  # Global JS: animation speed var + helpers
  tags$script(HTML("
    // Global animation speed — updated live by Shiny
    window.bootstrapAnimDelay = 1000;

    Shiny.addCustomMessageHandler('setAnimSpeed', function(val) {
      window.bootstrapAnimDelay = parseInt(val);
    });

    // Global cancel token: increment to cancel any running animation
    window.animGeneration = 0;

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
      window.animGeneration++;
      $('#sample_btn').prop('disabled', true).css('opacity', '0.3');      
      $('#bootstrap_btn').prop('disabled', false).css('opacity', '1');
      $('#bootstrap_1000_btn').prop('disabled', false).css('opacity', '1');
    });
    $(document).on('click', '#bootstrap_btn, #bootstrap_1000_btn', function() {
      // Cancel any in-progress animation before starting a new one
      window.animGeneration++;
    });
    $(document).on('click', '#reset_btn', function() {
      window.animGeneration++;
      $('#sample_btn').prop('disabled', false).css('opacity', '1');
      $('#bootstrap_btn').prop('disabled', true).css('opacity', '0.3');
      $('#bootstrap_1000_btn').prop('disabled', true).css('opacity', '0.3');
    });
    $(document).on('change', '#toggle_clt', function() {
      var cb = this;
      var track = cb.parentNode.querySelector('.toggle-track');
      var thumb = cb.parentNode.querySelector('.toggle-thumb');
      if (cb.checked) {
        track.style.backgroundColor = '#7c5cbf';
        thumb.style.transform = 'translateX(16px)';
      } else {
        track.style.backgroundColor = '#d4cdbf';
        thumb.style.transform = 'translateX(0)';
      }
    });
    $(document).on('click', '#info_btn', function() {
      $('#info_panel').toggleClass('open');
    });
    $(document).on('click', '#info_close', function() {
      $('#info_panel').removeClass('open');
    });
    $(document).on('mousedown', '#info_panel h3', function(e) {
      var panel = document.getElementById('info_panel');
      var startX = e.clientX - panel.getBoundingClientRect().left;
      var startY = e.clientY - panel.getBoundingClientRect().top;
      panel.style.transform = 'none';
      function onMove(e) {
        panel.style.left = (e.clientX - startX) + 'px';
        panel.style.top  = (e.clientY - startY) + 'px';
      }
      function onUp() {
        $(document).off('mousemove', onMove).off('mouseup', onUp);
      }
      $(document).on('mousemove', onMove).on('mouseup', onUp);
    });
  ")),
  
  div(class = "app-wrapper",
      
      div(class = "sidebar",
          div(class = "sidebar-title", "Settings"),
          
          div(class = "sidebar-controls",
              sliderInput("sample_size", "Sample Size",
                          min = 10, max = 75, value = 30, step = 1
              ),
              sliderInput("true_average", "Population Mean",
                          min = 5, max = 25, value = 15, step = 0.1
              )
          ),
          
          tags$div(style = "clear: both;"),
          div(class = "sidebar-divider"),
          
          actionButton("sample_btn", "Sample Carrots",
                       class = "sidebar-item active",
                       style = "width: 100%; text-align: left; background-color: #e8e0f5 !important; border: 1px solid #7c5cbf !important; white-space: normal; margin-bottom: 8px;"
          ),
          actionButton("bootstrap_btn", "Generate 1 Bootstrap Sample of Carrots",
                       class = "sidebar-item active",
                       style = "width: 100%; text-align: left; background-color: #e8e0f5 !important; border: 1px solid #7c5cbf !important; white-space: normal; margin-bottom: 8px;"
          ),
          actionButton("bootstrap_1000_btn", "Generate 1000 Bootstrap Samples",
                       class = "sidebar-item active",
                       style = "width: 100%; text-align: left; background-color: #e8e0f5 !important; border: 1px solid #7c5cbf !important; white-space: normal; margin-bottom: 8px;"
          ),
          actionButton("reset_btn", "Reset",
                       class = "sidebar-item",
                       style = "width: 100%; text-align: left; background-color: #f5e6e6 !important; border: 1px solid #c0392b !important; white-space: normal; margin-bottom: 8px; color: #c0392b !important;"
          ),
          div(class = "sidebar-divider"),
          tags$div(
            style = "padding: 4px;",
            tags$label(
              style = "color: #6b6459; font-size: 12px; text-transform: uppercase; letter-spacing: 0.05em; display: block; margin-bottom: 8px;",
              "Animation Speed"
            ),
            radioButtons("anim_speed", label = NULL,
                         choices = list("1x" = 1000, "2x" = 400, "5x" = 200),
                         selected = 1000,
                         inline = TRUE
            )
          ),
          tags$div(
            style = "position: absolute; bottom: 24px; left: 16px; right: 16px;",
            tags$button(
              id = "info_btn",
              "About Bootstrap Sampling",
              style = "width: 100%; padding: 10px 14px; border-radius: 6px; background-color: #1b3a6b; color: #ffffff; border: 1px solid #1b3a6b; font-size: 13px; font-family: Georgia, serif; cursor: pointer; text-align: left;"
            )
          )
      ),
      
      div(class = "main-content",
          div(class = "page-title", "Bootstrap Demonstration"),
          
          div(class = "sections-container",
              uiOutput("section1_ui"),
              uiOutput("section2_ui"),
              uiOutput("section3_ui")
          )
      ),
      tags$div(
        id = "info_panel",
        class = "info-panel",
        tags$span(class = "info-close", id = "info_close", HTML("&times;")),
        h3("What is Bootstrap Sampling?"),
        tags$p("Bootstrap sampling is a resampling technique used to estimate the distribution of a statistic without making assumptions about the underlying population."),
        tags$p("Starting from your original sample of n observations, a bootstrap sample is created by drawing n values at random with replacement — meaning the same observation can be picked multiple times."),
        tags$p("Each bootstrap sample will differ slightly from the original. By computing the mean of each bootstrap sample and repeating this many times, you build up a distribution of bootstrap means."),
        tags$p("This distribution approximates the sampling distribution of the mean — telling you how much your sample mean would vary if you repeated the study. It's a powerful way to quantify uncertainty without needing more data.")
      )
  )
)

server <- function(input, output, session) {
  
  # Push anim_speed to JS whenever it changes
  observeEvent(input$anim_speed, {
    session$sendCustomMessage("setAnimSpeed", input$anim_speed)
  }, ignoreInit = FALSE)
  
  sample_data <- eventReactive(input$sample_btn, {
    runif(n = isolate(input$sample_size), 0, 2 * isolate(input$true_average))
  })
  
  bootstrap_data <- eventReactive(input$bootstrap_btn, {
    req(sample_data())
    indices <- sample(seq_along(sample_data()), size = length(sample_data()), replace = TRUE)
    list(values = sample_data()[indices], indices = indices)
  })
  
  bootstrap_means         <- reactiveVal(c())
  bootstrap_active        <- reactiveVal(FALSE)
  bootstrap_current_mean  <- reactiveVal(NULL)
  histogram_means         <- reactiveVal(c())
  single_bootstrap_active <- reactiveVal(FALSE)
  last_bootstrap_indices  <- reactiveVal(NULL)
  sample_active           <- reactiveVal(FALSE)
  consolidated_active     <- reactiveVal(FALSE)
  bootstrap_count         <- reactiveVal(0)
  animation_pending       <- reactiveVal(FALSE)
  bootstrap_display_count <- reactiveVal(0)
  show_clt_curve           <- reactiveVal(FALSE)
  
  observeEvent(input$bootstrap_btn, {
    req(sample_data())
    indices  <- sample(seq_along(sample_data()), size = length(sample_data()), replace = TRUE)
    new_mean <- mean(sample_data()[indices])
    bootstrap_current_mean(round(new_mean, 3))
    bootstrap_active(TRUE)
    last_bootstrap_indices(list(values = sample_data()[indices], indices = indices))
    single_bootstrap_active(TRUE)
    consolidated_active(FALSE)
    session$userData$pending_mean  <- new_mean
    session$userData$pending_means <- NULL
    animation_pending(TRUE)
    bootstrap_display_count(bootstrap_display_count() + 1)
  }, ignoreInit = TRUE)
  
  observeEvent(input$bootstrap_1000_btn, {
    req(sample_data())
    new_means <- replicate(1000, {
      mean(sample(sample_data(), size = length(sample_data()), replace = TRUE))
    })
    last_indices <- sample(seq_along(sample_data()), size = length(sample_data()), replace = TRUE)
    bootstrap_current_mean(round(mean(sample_data()[last_indices]), 3))
    bootstrap_active(TRUE)
    last_bootstrap_indices(list(values = sample_data()[last_indices], indices = last_indices))
    single_bootstrap_active(TRUE)
    consolidated_active(FALSE)
    session$userData$pending_mean  <- NULL
    session$userData$pending_means <- new_means
    animation_pending(TRUE)
    bootstrap_display_count(bootstrap_display_count() + 1000)
  }, ignoreInit = TRUE)
  
  observeEvent(input$animation_done, {
    if (!animation_pending()) return()
    animation_pending(FALSE)
    
    if (!is.null(session$userData$pending_mean)) {
      bootstrap_means(c(bootstrap_means(), session$userData$pending_mean))
      session$userData$pending_mean <- NULL
    }
    if (!is.null(session$userData$pending_means)) {
      bootstrap_means(c(bootstrap_means(), session$userData$pending_means))
      session$userData$pending_means <- NULL
    }
    bootstrap_count(length(bootstrap_means()))
    histogram_means(bootstrap_means())
    consolidated_active(TRUE)
  })
  
  observeEvent(input$toggle_clt, {
    show_clt_curve(isTRUE(input$toggle_clt))
  }, ignoreInit = TRUE)
  
  observeEvent(input$reset_btn, {
    bootstrap_means(c())
    bootstrap_active(FALSE)
    bootstrap_current_mean(NULL)
    histogram_means(c())
    single_bootstrap_active(FALSE)
    last_bootstrap_indices(NULL)
    sample_active(FALSE)
    consolidated_active(FALSE)
    animation_pending(FALSE)
    bootstrap_display_count(0)
  }, ignoreInit = TRUE)
  
  observeEvent(input$sample_btn, {
    bootstrap_means(c())
    bootstrap_active(FALSE)
    bootstrap_current_mean(NULL)
    histogram_means(c())
    single_bootstrap_active(FALSE)
    last_bootstrap_indices(NULL)
    sample_active(TRUE)
    consolidated_active(FALSE)
    animation_pending(FALSE)
    bootstrap_display_count(0)
  }, ignoreInit = TRUE)
  
  candy_plot <- function(heights, title, animate = FALSE) {
    renderUI({
      if (animate) {
        req(single_bootstrap_active())
        req(!is.null(heights()))
      }
      req(heights())
      
      h_data <- if (animate) heights()$values else heights()
      idx    <- if (animate) heights()$indices else NULL
      n      <- length(h_data)
      
      max_val <- 2 * isolate(input$true_average)
      max_px  <- 50
      
      carrot_divs <- lapply(seq_along(h_data), function(i) {
        h  <- h_data[i]
        px <- max(12, round((h / max_val) * max_px))
        tags$div(
          id = if (animate) paste0("carrot-boot-", i) else paste0("carrot-orig-", i),
          style = paste0(
            "display: flex; flex-direction: column; align-items: center; justify-content: flex-end; gap: 4px;",
            if (animate) " display: none;" else " transition: filter 0.1s;"
          ),
          tags$div(
            style = paste0("font-size: ", px, "px; line-height: 1; filter: drop-shadow(0 2px 4px rgba(0,0,0,0.4));"),
            "🥕"
          ),
          tags$div(
            style = "font-size: 11px; font-weight: bold; color: #2d2a24;",
            round(h, 2)
          )
        )
      })
      
      grid_id <- if (animate) "boot-grid" else "orig-grid"
      tagList(
        tags$div(
          id = paste0(grid_id, "-wrapper"),
          style = "width: 100%; overflow: hidden;",
          tags$div(
            id = grid_id,
            style = "display: grid; grid-template-columns: repeat(15, 1fr); gap: 4px; padding: 8px 0; transform-origin: top left;",
            carrot_divs
          )
        ),
        tags$script(HTML(sprintf("
          (function() {
            var gridId = '%s';
            var wrapperId = '%s-wrapper';
            function scaleGrid() {
              var grid = document.getElementById(gridId);
              var wrapper = document.getElementById(wrapperId);
              if (!grid || !wrapper) return;
              grid.style.transform = 'none';
              grid.style.marginBottom = '';
              var naturalW = grid.offsetWidth;
              var availW = wrapper.offsetWidth;
              if (availW > 0 && naturalW > availW) {
                var scale = availW / naturalW;
                grid.style.transform = 'scale(' + scale + ')';
                grid.style.marginBottom = '-' + (grid.offsetHeight * (1 - scale)) + 'px';
              }
            }
            setTimeout(scaleGrid, 0);
            setTimeout(scaleGrid, 300);
            window.addEventListener('resize', scaleGrid);
          })();
        ", grid_id, grid_id))),
        if (animate) {
          indices_js  <- paste0("[", paste(idx, collapse = ","), "]")
          orig_count  <- length(sample_data())
          tags$script(HTML(sprintf("
            (function() {
              var n         = %d;
              var indices   = %s;
              var origCount = %d;
              // Capture the generation at the moment this animation starts.
              // If animGeneration changes (new button press), we stop.
              var myGen = ++window.animGeneration;
              var counts = {};
              
              // Build map of origIdx -> first i (1-based) where it appears
              var firstPos = {};
              for (var k = 0; k < indices.length; k++) {
                var oi = indices[k];
                if (!(oi in firstPos)) firstPos[oi] = k + 1;
              }

              function resetOrigCarrots() {
                for (var j = 1; j <= origCount; j++) {
                  var orig = document.getElementById('carrot-orig-' + j);
                  if (orig) {
                    orig.style.filter    = 'none';
                    orig.style.outline   = 'none';
                    orig.style.opacity   = '1';
                    orig.style.borderRadius = '';
                    var badges = orig.querySelectorAll('.count-badge');
                    badges.forEach(function(b) { b.remove(); });
                  }
                }
              }
              
              function revealCarrot(i) {
                // Abort if a newer animation has started
                if (window.animGeneration !== myGen) {
                  resetOrigCarrots();
                  return;
                }

                if (i > n) {
                  // Animation finished — restore last highlighted orig
                  var lastOrig = document.getElementById('carrot-orig-' + indices[n-1]);
                  if (lastOrig) {
                    lastOrig.style.filter      = 'none';
                    lastOrig.style.outline     = 'none';
                    lastOrig.style.borderRadius = '';
                    lastOrig.style.opacity     = '1';
                  }
                  
                  var meanEl = document.getElementById('bootstrap-mean');
                  if (meanEl) meanEl.style.opacity = '1';
                  Shiny.setInputValue('animation_done', Math.random());
                  return;
                }

                var origIdx = indices[i - 1];

                counts[origIdx] = (counts[origIdx] || 0) + 1;
                var cnt = counts[origIdx];
                var boot = document.getElementById('carrot-boot-' + i);
                if (!boot) return;

                if (cnt === 1) { boot.style.display = 'flex'; boot.style.opacity = '1'; }                                

                // On repeat draws, update badge on the FIRST occurrence of this origIdx
                var firstSlot = document.getElementById('carrot-boot-' + firstPos[origIdx]);
                if (cnt > 1 && firstSlot) {
                  var badge = firstSlot.querySelector('.count-badge');
                  if (!badge) {
                    badge = document.createElement('div');
                    badge.className = 'count-badge';
                    badge.style.cssText = 'position: absolute; top: 0; right: 0; background: #7c5cbf; color: white; font-size: 9px; font-weight: bold; border-radius: 8px; padding: 1px 4px; line-height: 1.4;';
                    firstSlot.style.position = 'relative';
                    firstSlot.appendChild(badge);
                  }
                  badge.textContent = 'x' + cnt;
                  badge.style.transition = 'none';
                  badge.style.transform = 'scale(1.5)';
                  setTimeout(function(b) {
                    b.style.transition = 'transform 0.15s';
                    b.style.transform = 'scale(1)';
                  }, 30, badge);
                }


                // Un-highlight previous orig
                if (i > 1) {
                  var prevOrig = document.getElementById('carrot-orig-' + indices[i-2]);
                  if (prevOrig) {
                    prevOrig.style.filter      = 'none';
                    prevOrig.style.outline     = 'none';
                    prevOrig.style.borderRadius = '';
                    prevOrig.style.opacity     = '1';
                  }
                }

                // Highlight current orig
                var origEl = document.getElementById('carrot-orig-' + indices[i-1]);
                if (origEl) {
                  origEl.style.opacity      = '1';
                  origEl.style.filter       = 'brightness(2) drop-shadow(0 0 8px white)';
                  origEl.style.outline      = '2px solid white';
                  origEl.style.borderRadius = '6px';
                }

                // Use live global speed; animate first 10 steps, then go instant
                var animSteps = window.bootstrapAnimDelay >= 1000 ? 10 : window.bootstrapAnimDelay >= 400 ? 20 : 50;
                var delay = (i <= animSteps) ? window.bootstrapAnimDelay : 0;
                setTimeout(function() { revealCarrot(i + 1); }, delay);
              }

              // Kick off: reset orig panel first, then start
              setTimeout(function() {
                if (window.animGeneration !== myGen) return;
                resetOrigCarrots();
                revealCarrot(1);
              }, 50);
            })();
          ", n, indices_js, orig_count)))
        }
      )
    })
  }
  
  ordinal <- function(n) {
    suffix <- if (n %% 100 %in% 11:13) "th"
    else if (n %% 10 == 1) "st"
    else if (n %% 10 == 2) "nd"
    else if (n %% 10 == 3) "rd"
    else "th"
    paste0(n, suffix)
  }
  
  output$section1_ui <- renderUI({
    if (!sample_active()) {
      div(class = "section-panel",
          h3("Sample of Carrot Lengths"),
          p("Press 'Sample Carrots' to generate a sample.")
      )
    } else {
      m <- round(mean(sample_data()), 2)
      div(class = "section-panel",
          h3("Sample of Carrot Lengths"),
          tags$p(style = "color: #7c5cbf; font-size: 12px; margin-bottom: 12px;",
                 paste0("Sample mean: ", m)
          ),
          tags$p(style = "color: #7c5cbf; font-size: 12px; margin-bottom: 12px;",
                 paste0("Sample size: ", length(sample_data()))
          ),
          uiOutput("sample_plot")
      )
    }
  })
  
  output$section2_ui <- renderUI({
    if (!single_bootstrap_active()) {
      div(class = "section-panel",
          h3("Bootstrap Sample"),
          p("Press 'Generate 1 Bootstrap Sample of Carrots' to sample with replacement from the original.")
      )
    } else {
      m <- round(bootstrap_current_mean(), 2)
      div(class = "section-panel",
          h3(paste0(ordinal(bootstrap_display_count()), " Bootstrap Sample")),
          tags$p(
            style = "color: #6b6459; font-size: 11px; margin-bottom: 4px; font-style: italic;",
            "Labels represent carrot lengths in centimetres"
          ),
          tags$p(
            id = "bootstrap-mean",
            style = paste0(
              "color: #7c5cbf; font-size: 12px; margin-bottom: 4px; transition: opacity 0.5s; opacity: ",
              if (consolidated_active()) "1" else "0", ";"
            ),
            paste0("Bootstrap mean: ", m)
          ),
          tags$p(style = "color: #7c5cbf; font-size: 12px; margin-bottom: 12px;",
                 paste0("Sample size: ", length(sample_data()))
          ),
          if (consolidated_active()) uiOutput("consolidated_plot") else uiOutput("bootstrap_plot")
      )
    }
  })
  
  output$consolidated_plot <- renderUI({
    req(last_bootstrap_indices())
    idx    <- last_bootstrap_indices()$indices
    counts <- table(idx)
    max_val <- 2 * isolate(input$true_average)
    max_px  <- 50
    
    unique_idx <- as.integer(names(counts))
    unique_idx <- unique_idx[order(sample_data()[unique_idx])]
    
    carrot_divs <- lapply(unique_idx, function(i) {
      h   <- sample_data()[i]
      px  <- max(12, round((h / max_val) * max_px))
      cnt <- as.integer(counts[as.character(i)])
      tags$div(
        style = "display: flex; flex-direction: column; align-items: center; justify-content: flex-end; gap: 2px; position: relative;",
        tags$div(
          style = paste0("font-size: ", px, "px; line-height: 1; filter: drop-shadow(0 2px 4px rgba(0,0,0,0.4));"),
          "🥕"
        ),
        if (cnt > 1) tags$div(
          style = "position: absolute; top: 0; right: 0; background: #7c5cbf; color: white; font-size: 9px; font-weight: bold; border-radius: 8px; padding: 1px 4px; line-height: 1.4;",
          paste0("x", cnt)
        ),
        tags$div(
          style = "font-size: 11px; font-weight: bold; color: #2d2a24;",
          round(h, 2)
        )
      )
    })
    
    grid_id <- "consol-grid"
    tagList(
      tags$div(
        id = paste0(grid_id, "-wrapper"),
        style = "width: 100%; overflow: hidden;",
        tags$div(
          id = grid_id,
          style = "display: grid; grid-template-columns: repeat(15, 1fr); gap: 4px; padding: 8px 0; transform-origin: top left;",
          carrot_divs
        )
      ),
      tags$script(HTML(sprintf("
        (function() {
          var gridId = '%s';
          var wrapperId = '%s-wrapper';
          function scaleGrid() {
            var grid = document.getElementById(gridId);
            var wrapper = document.getElementById(wrapperId);
            if (!grid || !wrapper) return;
            grid.style.transform = 'none';
            grid.style.marginBottom = '';
            var naturalW = grid.offsetWidth;
            var availW = wrapper.offsetWidth;
            if (availW > 0 && naturalW > availW) {
              var scale = availW / naturalW;
              grid.style.transform = 'scale(' + scale + ')';
              grid.style.marginBottom = '-' + (grid.offsetHeight * (1 - scale)) + 'px';
            }
          }
          setTimeout(scaleGrid, 0);
          setTimeout(scaleGrid, 300);
          window.addEventListener('resize', scaleGrid);
        })();
      ", grid_id, grid_id)))
    )
  })
  
  output$section3_ui <- renderUI({
    if (!bootstrap_active()) {
      div(class = "section-panel",
          h3("Bootstrap Means"),
          p("Press 'Generate 1000 Bootstrap Samples' to begin building the distribution.")
      )
    } else {
      div(class = "section-panel",
          tags$div(
            style = "display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #d4cdbf; padding-bottom: 10px; margin-bottom: 16px;",
            h3(style = "margin: 0; border: none; padding: 0;", "Bootstrap Distribution"),
            if (bootstrap_active()) tags$label(
              style = "display: flex; align-items: center; gap: 8px; font-size: 12px; color: #6b6459; cursor: pointer;",
              tags$div(
                style = "position: relative; width: 36px; height: 20px; flex-shrink: 0;",
                tags$input(
                  type  = "checkbox",
                  id    = "toggle_clt",
                  style = "opacity: 0; width: 0; height: 0; position: absolute;",
                  checked = if (show_clt_curve()) NA else NULL
                ),
                tags$div(
                  class = "toggle-track",
                  style = paste0(
                    "position: absolute; top: 0; left: 0; right: 0; bottom: 0;",
                    "background-color: ", if (show_clt_curve()) "#7c5cbf" else "#d4cdbf", ";",
                    "border-radius: 20px; transition: background 0.2s; cursor: pointer;"
                  )
                ),
                tags$div(
                  class = "toggle-thumb",
                  style = paste0(
                    "position: absolute; top: 3px; left: 3px;",
                    "width: 14px; height: 14px; background: white;",
                    "border-radius: 50%; transition: transform 0.2s; pointer-events: none;",
                    "transform: ", if (show_clt_curve()) "translateX(16px)" else "translateX(0)", ";"
                  )
                )
              ),
              "Sampling Distribution"
            )
          ),
          tags$p(style = "color: #7c5cbf; font-size: 13px; margin-bottom: 12px;",
                 paste0(length(bootstrap_means()), " bootstrap samples")
          ),
          if (length(histogram_means()) > 0) tagList(
            plotOutput("bootstrap_hist", height = "250px"),
            tags$div(
              style = "display: flex; gap: 24px; margin-top: 10px; font-size: 13px; flex-wrap: wrap;",
              tags$div(
                style = "display: flex; align-items: center; gap: 8px;",
                tags$div(style = "width: 24px; border-top: 2px dashed #E69F00;"),
                tags$span(style = "color: #6b6459;",
                          paste0("Mean of Bootstrap Means: ", round(mean(histogram_means()), 2))
                )
              ),
              tags$div(
                style = "display: flex; align-items: center; gap: 8px;",
                tags$div(style = "width: 24px; border-top: 2px dashed #CC79A7;"),
                tags$span(style = "color: #6b6459;",
                          paste0("Population Mean: ", isolate(input$true_average))
                )
              ),
              tags$div(
                style = "display: flex; align-items: center; gap: 8px;",
                tags$div(style = "width: 24px; border-top: 2px dashed #56B4E9;"),
                tags$span(style = "color: #6b6459;",
                          paste0("Sample Mean: ", round(mean(isolate(sample_data())), 2))
                )
              )
            )
          )
      )
    }
  })
  
  output$bootstrap_hist <- renderPlot({
    req(length(histogram_means()) > 0)
    means     <- histogram_means()
    
    all_markers <- c(means, mean(means), isolate(input$true_average), isolate(mean(sample_data())))
    x_min     <- min(means) - 1
    x_max     <- max(means) + 1
    samp_min  <- floor(min(isolate(sample_data())))
    samp_max  <- ceiling(max(isolate(sample_data())))
    bin_width <- (samp_max - samp_min) / 40

    h_info <- hist(means, plot = FALSE, breaks = seq(samp_min, samp_max, by = bin_width))
    y_max  <- max(h_info$density) * 1.3
    
    par(bg = "#ede8de", mar = c(4, 4, 1, 1))
    hist(means,
         col      = adjustcolor("#7c5cbf", alpha.f = 0.2),
         border   = "#f5f0e8",
         main     = "",
         xlab     = "Bootstrap Mean",
         ylab     = "Frequency",
         col.lab  = "#6b6459",
         col.axis = "#6b6459",
         xaxt = 'n',
         breaks   = seq(samp_min, samp_max, by = bin_width),
         xlim     = c(samp_min, samp_max),
         freq     = FALSE
    )
    segments(x0 = round(mean(means), 2),                  y0 = 0, y1 = y_max, col = "#E69F00", lwd = 6, lty = 2)
    segments(x0 = round(isolate(input$true_average), 2),  y0 = 0, y1 = y_max, col = "#CC79A7", lwd = 2, lty = 3)
    segments(x0 = round(isolate(mean(sample_data())), 2), y0 = 0, y1 = y_max, col = "#56B4E9", lwd = 2, lty = 4)
    true_mean <- isolate(input$true_average)
    true_max  <- 2 * true_mean
    n_samp    <- length(isolate(sample_data()))
    clt_sd    <- (true_max / sqrt(12)) / sqrt(n_samp)
    x_seq     <- seq(floor(min(isolate(sample_data()))), ceiling(max(isolate(sample_data()))), length.out = 300)
    if (show_clt_curve()) {
      lines(x_seq, dnorm(x_seq, mean = true_mean, sd = clt_sd),
            col = adjustcolor("#2d2a24", alpha.f = 0.5), lwd = 2, lty = 1)
    }
    x_tick_min <- floor(min(isolate(sample_data())))
    x_tick_max <- ceiling(max(isolate(sample_data())))
    tick_step  <- max(1, round((samp_max - samp_min) / 10))
    tick_at    <- pretty(seq(samp_min, samp_max, by = tick_step), n = 10)
    axis(1, at = seq(samp_min, samp_max, by = 1), labels = FALSE, tck = -0.02, col = "#6b6459")
    axis(1, at = tick_at, labels = TRUE, tck = -0.04, col = "#6b6459", col.axis = "#6b6459")
  }, bg = "#ede8de")
  
  output$sample_plot    <- candy_plot(sample_data, "Original Sample", animate = FALSE)
  output$bootstrap_plot <- candy_plot(last_bootstrap_indices, "Bootstrap Sample", animate = TRUE)
  
}

shinyApp(ui = ui, server = server)