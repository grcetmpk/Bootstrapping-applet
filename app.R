library(shiny)

ui <- fluidPage(
  tags$head(
    tags$style(HTML("
      /* Base styles. Set colours, font, etc. HTML overrides custom CSS.*/
      body {
        background-color: #f5f0e8;
        color: #2d2a24;
        font-family: 'Georgia', serif;
        margin: 0;
      }

      /* App wrapper. Orients sidebar left and main right */
      .app-wrapper {
        display: flex;
        min-height: 100vh;
      }

      /* Sidebar. Sets the sidebar look (override base). Padding, height make it span full 
      column. align-self makes it distinct from main. position keeps it in view, no scroll.*/
      .sidebar {
        width: 330px;
        min-width: 200px;
        background-color: #ede8de;
        border-right: 1px solid #d4cdbf;
        padding: 12px 16px;
        display: flex;
        flex-direction: column;
        position: sticky;
        top: 0;
        height: 100vh;
        align-self: flex-start;
        overflow-y: auto;
      }

      /* Styles the 'Settings' font only*/
      .sidebar-title {
        font-size: 18px;
        font-weight: bold;
        color: #7c5cbf;
        margin-bottom: 2px;
        letter-spacing: 0.05em;
      }

      /* These control how the sidebar sliders look  */
      .sidebar-controls {
        padding: 8px 4px;
        width: 100%;
        display: block;
      }

      .sidebar-controls .form-group {
        margin-bottom: 0px;
      }

      .sidebar-controls label {
        color: #6b6459;
        font-size: 15px;
        letter-spacing: 0.05em;
        margin-bottom: 6px;
        display: block;
      }

      /*  control the colour of slider itself */
      .sidebar-controls .irs--shiny .irs-bar,
      .sidebar-controls .irs--shiny .irs-single {
        background: #7c5cbf;
        border-color: #7c5cbf;
      }

      .sidebar-controls .irs--shiny .irs-handle {
        border-color: #7c5cbf;
      }
      
      /*  Line to divide parts of sidebar */
      .sidebar-divider {
        border-top: 1px solid #d4cdbf;
        margin: 8px 0 16px 0;
      }
      
      /* Hides tick marks below slider  */
      .irs-grid {
        display: none !important;
      }
      
      /* Target button wrappers */
      #sample_btn, #bootstrap_btn, #bootstrap_1000_btn, #reset_btn,
      #sample_btn:focus, #sample_btn:active, #sample_btn:focus-visible,
      #bootstrap_btn:focus, #bootstrap_btn:active, #bootstrap_btn:focus-visible,
      #bootstrap_1000_btn:focus, #bootstrap_1000_btn:active, #bootstrap_1000_btn:focus-visible,
      #reset_btn:focus, #reset_btn:active, #reset_btn:focus-visible {
        outline: none !important;
        box-shadow: none !important;
        filter: none !important;
        transition: all 0.25s ease !important;
      }
      
      #sample_btn, #bootstrap_btn, #bootstrap_1000_btn {
        color: #7c5cbf !important;
      }
      
      #reset_btn {
        color: #c0392b !important;
      }
      
      /* Hover effects for purple buttons */
      #sample_btn:hover:not(:disabled):not([disabled]),
      #bootstrap_btn:hover:not(:disabled):not([disabled]),
      #bootstrap_1000_btn:hover:not(:disabled):not([disabled]) {
        background-color: #ddd1f0 !important;
        border-color: #6b5aad !important;
        color: #5a4a9a !important;
      }
      
      /* Hover effects for reset button */
      #reset_btn:hover:not(:disabled):not([disabled]) {
        background-color: #ffe8e6 !important;
        border-color: #a02d20 !important;
      }
      
      /* Disabled state */
      #sample_btn:disabled, #sample_btn[disabled],
      #bootstrap_btn:disabled, #bootstrap_btn[disabled],
      #bootstrap_1000_btn:disabled, #bootstrap_1000_btn[disabled],
      #reset_btn:disabled, #reset_btn[disabled] {
        opacity: 0.3 !important;
        cursor: not-allowed !important;
      }

      /*  control how action buttons look. cursor changes pointer to hand when hover  */
      .sidebar-item {
        padding: 10px 14px;
        border-radius: 6px;
        cursor: pointer;
        color: #6b6459;
        font-size: 14px;
        font-weight: bold;
        transition: background 0.2s, color 0.2s;
      }

      .sidebar-item:hover {
        background-color: #d4cdbf;
        color: #2d2a24;
      }

      /* Main content. Sets main design of main panel. */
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
      
      .population-panel {
        position: relative;
        min-height: 180px;
        overflow: hidden;
        display: flex;
        flex-direction: column;
      }
      
      .population-panel h3 { 
        flex-shrink: 0;
        margin-bootom: 0;
      }
      
      .population-field-bg {
        flex: 1; 
        background-image: url('carrot_field.jpg');
        background-size: cover;
        background-position: center;
        position: relative;
        margin: -15px -24px -24px -24px;
      }
      
      .flying-carrot {
        position: fixed;
        font-size: 20px;
        pointer-events: none;
        z-index: 2000;
        transform: translate(-50%, -50%);
        transition: left 0.7s ease-in-out, top 0.7s ease-in-out,
                    font-size 0.7s ease-in-out, opacity 0.25s ease 0.45s;
        will-change: left, top;
      }

      /*  Styles the panel, heading and paragraph of the three blocks.  */
      .section-panel {
        background-color: #ede8de;
        border: 1px solid #d4cdbf;
        border-radius: 10px;
        padding: 24px;
      }

      .section-panel h3 {
        margin-top: 0;
        font-size: 18px;
        font-weight: bold;
        color: #7c5cbf;
        letter-spacing: 0.04em;
        border-bottom: 1px solid #d4cdbf;
        padding-bottom: 10px;
        margin-bottom: 16px;
      }

      .section-panel p {
        color: #6b6459;
        font-size: 15px;
        line-height: 1.6;
        margin: 0;
      }

      .page-title {
        font-size: 22px;
        font-weight: bold;
        color: #2d2a24;
        margin-bottom: 4px;
      }

      /*  controls how info panel looks in closed, open, forms. Z-index forces it 
      to render above other content. top, transform, left set it at centre. */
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
      
      /* Hover styles for help buttons (Tutorial and About Bootstrap Sampling) */
      #tutorial_btn, #info_btn, #history_btn {
        transition: background-color 0.2s ease, border-color 0.2s ease, color 0.2s ease !important;
      }
      
      #tutorial_btn:hover, #info_btn:hover, #history_btn:hover {
        background-color: #ddd1f0 !important;
        border-color: #6b5aad !important;
        color: #5a4a9a !important;
      }
      
    "))
  ),
  
  # Global JS: animation speed var + helpers
  # anything with # is pointing at a tag somewhere in script. function params are passed from action.
  tags$script(HTML("
    // Global (through window.) animation speed — updated live by Shiny
    window.bootstrapAnimDelay = 1000;

    // listens for radio button click and changes animation speed
    Shiny.addCustomMessageHandler('setAnimSpeed', function(val) {
      window.bootstrapAnimDelay = parseInt(val);
    });

    // Global cancel token: increment to cancel any running animation
    window.animGeneration = 0;

    //Checks and resets buttons if idle (nothing pressed/ongoing)
    $(document).on('shiny:idle', function() {
      if (!$('#sample_btn').prop('disabled')) $('#sample_btn').css('opacity', '1');
      if (!$('#bootstrap_btn').prop('disabled')) $('#bootstrap_btn').css('opacity', '1');
      if (!$('#bootstrap_1000_btn').prop('disabled')) $('#bootstrap_1000_btn').css('opacity', '1');
    });
    //Fires when app first opens to immediately disable bootstrpa buttons
    $(document).on('shiny:connected', function() {
      $('#bootstrap_btn').prop('disabled', true).css('opacity', '0.3');
      $('#bootstrap_1000_btn').prop('disabled', true).css('opacity', '0.3');
    });
    //On clicks disable curretn animation to what is just clicked.
    //enables and disables buttons as needed.
    $(document).on('click', '#sample_btn', function() {
      window.animGeneration++;
      window.sampleJustDrawn = true;
      $('#sample_btn').prop('disabled', true).css('opacity', '0.3');
      $('#bootstrap_btn').prop('disabled', false).css('opacity', '1');
      $('#bootstrap_1000_btn').prop('disabled', false).css('opacity', '1');
    });
    $(document).on('click', '#bootstrap_btn, #bootstrap_1000_btn', function() {
      // Cancel any in-progress animation before starting a new one
      window.animGeneration++;
      $('#bootstrap_btn').prop('disabled', true).css('opacity', '0.3');
      $('#bootstrap_1000_btn').prop('disabled', true).css('opacity', '0.3');
    });
    $(document).on('click', '#reset_btn', function() {
      window.animGeneration++;
      $('#sample_btn').prop('disabled', false).css('opacity', '1');
      $('#bootstrap_btn').prop('disabled', true).css('opacity', '0.3');
      $('#bootstrap_1000_btn').prop('disabled', true).css('opacity', '0.3');
    });
    //Controls the toggle for sampling distribution since its custom. Change colour and position.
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
    $(document).on('change', '#toggle_ci', function() {
      var cb = this;
      var track = cb.parentNode.querySelector('.toggle-track-ci');
      var thumb = cb.parentNode.querySelector('.toggle-thumb-ci');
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
    //Moves the open panel live as its being dragged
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
    $(document).on('click', '#tutorial_btn', function() {
      $('#tutorial_panel').toggleClass('open');
    });
    $(document).on('click', '#tutorial_close', function() {
      $('#tutorial_panel').removeClass('open');
    });
    $(document).on('mousedown', '#tutorial_panel h3', function(e) {
      var panel = document.getElementById('tutorial_panel');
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
    $(document).on('click', '#history_btn', function() {
      $('#history_panel').toggleClass('open');
    });
    $(document).on('click', '#history_close', function() {
      $('#history_panel').removeClass('open');
    });
    $(document).on('mousedown', '#history_panel h3', function(e) {
      var panel = document.getElementById('history_panel');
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
    $(document).on('shiny:value', function(event) {
      if (event.name === 'sample_plot' && window.sampleJustDrawn) {
        window.sampleJustDrawn = false;
        setTimeout(flyInSampleCarrots, 30);
      }
    });
    
    function flyInSampleCarrots() {
      var myGen = ++window.animGeneration;
      var field = document.getElementById('population-field');
      var targets = Array.prototype.slice.call(document.querySelectorAll('#orig-grid > div'));
      if (!field || targets.length === 0) return;
    
      var fieldRect = field.getBoundingClientRect();
      var fieldValid = fieldRect.width > 0 && fieldRect.height > 0;
    
      function flightDurationMs() {
        var scale = window.bootstrapAnimDelay / 1000;
        return Math.max(120, Math.round(700 * scale));
      }
    
      var animSteps = window.bootstrapAnimDelay >= 1000 ? 10 : window.bootstrapAnimDelay >= 400 ? 20 : 50;
      var ANIMATE_COUNT = Math.min(animSteps, targets.length);
    
      // Launches ONE carrot's flight; calls onDone() when it lands (or times out)
      function launchCarrot(target, onDone) {
        target.style.display = 'flex';
        target.style.opacity = '0';
        var targetRect = target.getBoundingClientRect();
        target.style.display = 'none';
    
        var emojiEl = target.querySelector('div');
        var endFontSize = emojiEl ? getComputedStyle(emojiEl).fontSize : '20px';
        var dur = flightDurationMs();
    
        var startX = fieldValid ? fieldRect.left + Math.random() * fieldRect.width  : fieldRect.left + fieldRect.width / 2;
        var startY = fieldValid ? fieldRect.top  + Math.random() * fieldRect.height : fieldRect.top  + fieldRect.height / 2;
    
        var clone = document.createElement('div');
        clone.className = 'flying-carrot';
        clone.textContent = '🥕';
        clone.style.transition = 'left ' + dur + 'ms ease-in-out, top ' + dur + 'ms ease-in-out, ' +
                                  'font-size ' + dur + 'ms ease-in-out, opacity 200ms ease ' + Math.max(0, dur - 150) + 'ms';
        clone.style.left = startX + 'px';
        clone.style.top  = startY + 'px';
        clone.style.fontSize = '20px';
        clone.style.opacity = '1';
        document.body.appendChild(clone);
    
        void clone.offsetWidth;
    
        var endX = targetRect.left + targetRect.width / 2;
        var endY = targetRect.top + (targetRect.height - (emojiEl ? emojiEl.offsetHeight / 2 : 0));
        clone.style.left = endX + 'px';
        clone.style.top  = endY + 'px';
        clone.style.fontSize = endFontSize;
        clone.style.opacity = '0';
    
        var settled = false;
        function finish() {
          if (settled) return;
          settled = true;
          clone.remove();
          if (window.animGeneration !== myGen) return;
          target.style.display = 'flex';
          target.style.opacity = '1';
          onDone();
        }
    
        clone.addEventListener('transitionend', function handler(e) {
          if (e.propertyName !== 'left') return;
          clone.removeEventListener('transitionend', handler);
          finish();
        });
        setTimeout(finish, dur + 300);
      }
    
      // First 10: sequential, one lands before the next launches
      function flyOne(i) {
        if (window.animGeneration !== myGen) return;
        if (i >= ANIMATE_COUNT) {
          flyRestTogether(i);
          return;
        }
        launchCarrot(targets[i], function() { flyOne(i + 1); });
      }
    
      // Remaining: launch (almost) all at once, tiny stagger so browser doesn't choke rendering N clones same tick
      function flyRestTogether(fromIndex) {
        if (window.animGeneration !== myGen) return;
        for (var j = fromIndex; j < targets.length; j++) {
          (function(target) {
            setTimeout(function() {
              if (window.animGeneration !== myGen) return;
              launchCarrot(target, function() {});
            }, (j - fromIndex) * 1); // ~1ms stagger — effectively simultaneous, avoids same-frame reflow storms
          })(targets[j]);
        }
      }
    
      flyOne(0);
    }
  ")),
  
  # this is all the visible UI parts, in both sidebar and main panel.
  # class links to CSS above and style gives additional CSS. 
  # For button, the first var is the inputID, second is label
  div(class = "app-wrapper",
      
      div(class = "sidebar",
          div(class = "sidebar-title", "Settings"),
          div(class = "sidebar-controls",
              sliderInput("sample_size", "Sample Size",
                          min = 10, max = 75, value = 30, step = 1),
              sliderInput("true_average", "Population Mean",
                          min = 5, max = 25, value = 15, step = 0.1),
              selectInput("estimator", label = "Estimator",
                          choices = list("Mean" = "mean", "Median" = "median", "Minimum" = "minimum"),
                          selected = "mean")
          ),
          tags$div(
            style = "padding: 5px;",
            tags$label(
              style = "color: #6b6459; font-size: 15px; letter-spacing: 0.05em; display: block; margin-bottom: 8px;",
              "  Animation Speed"),
            radioButtons("anim_speed", label = NULL,
                         choices = list("1x" = 1000, "2x" = 400, "5x" = 200),
                         selected = 1000,
                         inline = TRUE)
          ),
          div(class = "sidebar-divider"),
          div(class = "sidebar-title", "App Controls"),
          actionButton("sample_btn", "Sample Carrots",
                       class = "sidebar-item active",
                       style = "width: 100%; text-align: left; background-color: #e8e0f5 !important; border: 1px solid #7c5cbf !important; white-space: normal; margin-bottom: 8px; transition: all 0.2s ease !important;"
          ), actionButton("bootstrap_btn", "Generate 1 Bootstrap Sample",
                          class = "sidebar-item active",
                          style = "width: 100%; text-align: left; background-color: #e8e0f5 !important; border: 1px solid #7c5cbf !important; white-space: normal; margin-bottom: 8px; transition: all 0.2s ease !important;"
          ), actionButton("bootstrap_1000_btn", "Generate 1000 Bootstrap Samples",
                          class = "sidebar-item active",
                          style = "width: 100%; text-align: left; background-color: #e8e0f5 !important; border: 1px solid #7c5cbf !important; white-space: normal; margin-bottom: 8px; transition: all 0.2s ease !important;"
          ), actionButton("reset_btn", "Reset",
                          class = "sidebar-item",
                          style = "width: 100%; text-align: left; background-color: #f5e6e6 !important; border: 1px solid #c0392b !important; white-space: normal; margin-bottom: 8px; color: #c0392b !important; transition: all 0.2s ease !important;"
          ),
          div(class = "sidebar-divider"),
          
          div(class = "sidebar-title", "Help",   style = "margin-top: auto;"),
          tags$div(
            style = "margin-top: 10px;",
            tags$button(
              id = "tutorial_btn", "Tutorial",
              style = "width: 100%; padding: 7px 10px; border-radius: 6px; background-color: #e8e0f5; color: #7c5cbf; border: 1px solid #7c5cbf; font-size: 15px; font-family: Georgia, serif; cursor: pointer; text-align: left; margin-top: 4px;margin-bottom: 4px;"
            ),
            tags$button(
              id = "info_btn", "About Bootstrap Sampling",
              style = "width: 100%; padding: 7px 10px; border-radius: 6px; background-color: #e8e0f5; color: #7c5cbf; border: 1px solid #7c5cbf; font-size: 15px; font-family: Georgia, serif; cursor: pointer; text-align: left;"
            )
          )
      ),
      
      div(class = "main-content",
          div(class = "page-title", "Bootstrap Demonstration"),
          div(class = "sections-container",
              div(class = "section-panel population-panel", id = "population_panel",
                  h3("Population of Carrots"),
                  div(class = "population-field-bg",
                      tags$div(id = "population-field",
                               style = "position:absolute; inset:0;")
                  )
              ),
              uiOutput("section1_ui"),
              uiOutput("section2_ui"),
              uiOutput("section3_ui")
          ),
          tags$p(
            style = "color: #6b6459; font-size: 11px; margin-top: 4px;",
            "Developed by Justin Zhang and Grace Tompkins at the University of British Columbia.",
            tags$a("Click here for GitHub Repo.",
                   href = "https://github.com/grcetmpk/Bootstrapping-applet.git",
                   target = "_blank",  #opens new tab
                   style = "color: #7c5cbf;")
          )
      ),
      tags$div(
        id = "tutorial_panel",
        class = "info-panel",
        tags$span(class = "info-close", id = "tutorial_close", HTML("&times;")),
        h3("Tutorial"),
        tags$p('Consider a population of carrots in the garden! A gardener is curious about the average length of their carrots (measured in centimeters). The gardener will only have access to a random sample of carrots to examine how their carrots are growing.'),
        tags$p('To obtain a random sample of carrots:'),
        #these blocks let us control the list, and push it in (padding left), and line break after
        tags$ul(
          style = "color: #6b6459; font-size: 13px; line-height: 1.7; padding-left: 32px; margin: 0 0 20px 0;",
          tags$li('Control the sample size (the number of carrots you will randomly sample from the population) using the "Sample Size" slider.'),
          tags$li('Control the average length of carrots in the entire population by increasing or decreasing the "Population Mean" slider.'),
          tags$li('Press the "Sample Carrots" (once) to get a random sample of carrots. This is the sample you will bootstrap from.')
        ),
        tags$p('To perform bootstrapping:'),
        tags$ul(
          style = "color: #6b6459; font-size: 13px; line-height: 1.7; padding-left: 32px; margin: 0 0 20px 0;",
          tags$li('Press the "Generate 1 Bootstrap Sample" button to view the resampling process for one bootstrap sample. Here, carrots will be sampled with replacement from the sample. You can continue to press this button to bootstrap many times individually.'),
          tags$li('Alternatively, press the "Generate 1000 Bootstrap Samples" to generate 1000 bootstrap samples simultaneously.')
        ),
        tags$p('As you perform bootstrapping, the bootstrapping distribution will be plotted at the bottom of the app. Compare this to the sampling distribution using the "Sampling Distribution" toggle on the plot.'),
        tags$p('To learn more about bootstrap sampling, press the "About Bootstrap Sampling" button on the bottom lefthand side of the application.')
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
      ),
      tags$div(
        id = "history_panel",
        class = "info-panel",
        tags$span(class = "info-close", id = "history_close", HTML("&times;")),
        h3("Bootstrap History"),
        uiOutput("history_list")
      ),
      
  )
)

server <- function(input, output, session) {
  
  set.seed(100)
  # Push anim_speed to JS whenever it changes, set start speed
  observeEvent(input$anim_speed, {
    session$sendCustomMessage("setAnimSpeed", input$anim_speed)
  }, ignoreInit = FALSE)
  
  #samples data when button pressed
  sample_data <- eventReactive(input$sample_btn, {
    runif(n = isolate(input$sample_size), 0, 2 * isolate(input$true_average))
  })
  
  #list of reactive values that trigger events
  current_estimator       <- reactiveVal("mean") #current chosen estimator
  bootstrap_samples       <- reactiveVal(list()) #the raw samples
  bootstrap_count         <- reactiveVal(0) #for EBD
  bootstrap_active        <- reactiveVal(FALSE) #whether sec3 shows
  single_bootstrap_active <- reactiveVal(FALSE) #whether sec2 shows
  last_bootstrap_indices  <- reactiveVal(NULL)  #most recent bootstrap for animation
  sample_active           <- reactiveVal(FALSE) #whether sec1 shows
  consolidated_active     <- reactiveVal(FALSE) #switch between animation and final view
  animation_pending       <- reactiveVal(FALSE)  #blocks EBD from updating until sample
  bootstrap_display_count <- reactiveVal(0)  #total samples drawn, displayed sec2,3
  show_clt_curve          <- reactiveVal(FALSE)  #whether to hyperimpose curve
  show_ci                 <- reactiveVal(FALSE)   #whether to include plausible range
  
  computed_means <- reactive({
    req(length(bootstrap_samples()) > 0)
    est <- current_estimator()
    fn <- switch(est,
                 "mean"    = mean,
                 "median"  = median,
                 "minimum" = min
    )
    sapply(bootstrap_samples()[seq_len(bootstrap_count())], fn)
  })
  
  #on bootstrap sample click
  observeEvent(input$bootstrap_btn, {
    req(sample_data())
    indices  <- sample(seq_along(sample_data()), size = length(sample_data()), replace = TRUE)
    bootstrap_samples(c(bootstrap_samples(), list(sample_data()[indices])))
    new_mean <- mean(sample_data()[indices])
    bootstrap_active(TRUE)
    last_bootstrap_indices(list(values = sample_data()[indices], indices = indices))
    single_bootstrap_active(TRUE)
    consolidated_active(FALSE)
    session$userData$pending_mean  <- new_mean #temp stores data to wait for animation
    session$userData$pending_means <- NULL
    animation_pending(TRUE)
    bootstrap_display_count(bootstrap_display_count() + 1)
  }, ignoreInit = TRUE)
  
  #on generate 1000 samples click
  observeEvent(input$bootstrap_1000_btn, {
    req(sample_data())
    all_indices <- replicate(1000,
                             sample(seq_along(sample_data()), size = length(sample_data()), replace = TRUE),
                             simplify = FALSE
    )
    all_samples <- lapply(all_indices, function(idx) sample_data()[idx])
    bootstrap_samples(c(bootstrap_samples(), all_samples))
    last_indices <- all_indices[[1000]]
    bootstrap_active(TRUE)
    last_bootstrap_indices(list(values = sample_data()[last_indices], indices = last_indices))
    single_bootstrap_active(TRUE)
    consolidated_active(FALSE)
    session$userData$pending_mean  <- NULL
    session$userData$pending_means <- sapply(all_samples, mean)
    animation_pending(TRUE)
    bootstrap_display_count(bootstrap_display_count() + 1000)
  }, ignoreInit = TRUE)
  
  #when the JS sends info that animation done. update EBD's
  observeEvent(input$animation_done, {
    if (!animation_pending()) return()
    animation_pending(FALSE)
    
    if (!is.null(session$userData$pending_mean)) {
      bootstrap_count(bootstrap_count() + 1)
      session$userData$pending_mean <- NULL
    }
    if (!is.null(session$userData$pending_means)) {
      bootstrap_count(bootstrap_count() + length(session$userData$pending_means))
      session$userData$pending_means <- NULL
    }
    consolidated_active(TRUE)
  })
  
  #when sampling dist button toggled
  observeEvent(input$toggle_clt, {
    show_clt_curve(isTRUE(input$toggle_clt))
  }, ignoreInit = TRUE)
  
  #when plausible range button toggled
  observeEvent(input$toggle_ci, {
    show_ci(isTRUE(input$toggle_ci))
  }, ignoreInit = TRUE)
  
  #to reset everything
  observeEvent(input$reset_btn, {
    bootstrap_samples(list())
    bootstrap_count(0)
    bootstrap_active(FALSE)
    single_bootstrap_active(FALSE)
    last_bootstrap_indices(NULL)
    sample_active(FALSE)
    consolidated_active(FALSE)
    animation_pending(FALSE)
    bootstrap_display_count(0)
    show_clt_curve(FALSE)
    show_ci(FALSE)
  }, ignoreInit = TRUE)
  
  #when sample taken, resets everything
  observeEvent(input$sample_btn, {
    bootstrap_samples(list())
    bootstrap_count(0)
    bootstrap_active(FALSE)
    single_bootstrap_active(FALSE)
    last_bootstrap_indices(NULL)
    sample_active(TRUE)
    consolidated_active(FALSE)
    animation_pending(FALSE)
    bootstrap_display_count(0)
  }, ignoreInit = TRUE)
  
  observeEvent(input$estimator, {
    current_estimator(input$estimator)
  })
  
  carrot_grid <- function(grid_id, carrot_divs) {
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
      #this function scales down the grid to make sure carrots dont overflow
      #sprintf inserts grid_id (here) where %s placeholder is
      #grid is carrots, wrapper is panel, so rescale if carrot total width too wide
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
            // Track listeners per gridId so re-renders don't stack duplicates
            window.scaleGridListeners = window.scaleGridListeners || {};
            if (window.scaleGridListeners[gridId]) {
              window.removeEventListener('resize', window.scaleGridListeners[gridId]);
            }
            window.scaleGridListeners[gridId] = scaleGrid;
            
            setTimeout(scaleGrid, 0);
            setTimeout(scaleGrid, 300);
            window.addEventListener('resize', scaleGrid);
          })();
        ", grid_id, grid_id)))
    )
  }
  
  candy_plot <- function(heights, animate = FALSE, fly_in = FALSE) {
    renderUI({ 
      #this return R shiny object (in this case a plot)
      #req requires the reactives to be true otherwise wont run
      if (animate) { 
        req(single_bootstrap_active())
        req(!is.null(heights()))
      }
      req(heights())
      
      #obtain the current (bootstrap) sample data
      h_data <- if (animate) heights()$values else heights()
      idx    <- if (animate) heights()$indices else NULL
      n      <- length(h_data)
      
      max_val <- 2 * isolate(input$true_average)
      max_px  <- 50 #max font size
      
      #loops over each carrot and builds the HTML output (carrot of some size and label)
      carrot_divs <- lapply(seq_along(h_data), function(i) {
        h  <- h_data[i]
        px <- max(12, round((h / max_val) * max_px))
        tags$div(
          id = if (animate) paste0("carrot-boot-", i) else paste0("carrot-orig-", i),
          style = paste0(
            "display: flex; flex-direction: column; align-items: center; justify-content: flex-end; gap: 4px;",
            if (animate || fly_in) " display: none; opacity: 0;" else " transition: filter 0.1s;"
          ),
          tags$div(style = paste0("font-size: ", px, "px; line-height: 1; filter: drop-shadow(0 2px 4px rgba(0,0,0,0.4));"), "🥕"),
          tags$div(style = "font-size: 13px; font-weight: bold; color: #2d2a24;", round(h, 2))
        )
      })
      
      #tells the plot output which grid is being changed (sample or bootstrap)
      grid_id <- if (animate) "boot-grid" else "orig-grid"
      #the return HTML object
      tagList(
        carrot_grid(grid_id, carrot_divs),
        #this HTML block governs the animation display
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
              //counts and firstPos are dicts
              var counts = {};
              
              // Build map of origIdx -> first i (1-based) where it appears, for the ticks
              var firstPos = {};
              for (var k = 0; k < indices.length; k++) {
                var oi = indices[k];
                if (!(oi in firstPos)) firstPos[oi] = k + 1;
              }
  
              // resets the sample block carrots to original looks from prev iteration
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
              
              // recursive function to reveal each carrot
              function revealCarrot(i) {
                // Abort if a newer animation has started, tracked above
                if (window.animGeneration !== myGen) {
                  resetOrigCarrots();
                  return;
                }

                if (i > n) {
                  // Animation finished (controlled by n - speed) — restore last highlighted orig
                  resetOrigCarrots()
                  
                  var meanEl = document.getElementById('bootstrap-mean'); //now display mean
                  if (meanEl) meanEl.style.opacity = '1';
                  $('#bootstrap_btn').prop('disabled', false).css('opacity', '1');
                  $('#bootstrap_1000_btn').prop('disabled', false).css('opacity', '1');
                  //trick to force R to fire the observeEvent, because it doesnt fot duplicates, which random will never be
                  Shiny.setInputValue('animation_done', Math.random()); 
                  return;
                }

                //get curretn carrot from dict and increment count
                var origIdx = indices[i - 1];
                counts[origIdx] = (counts[origIdx] || 0) + 1;
                var cnt = counts[origIdx];
                //ensures carrot exists
                var boot = document.getElementById('carrot-boot-' + i);
                if (!boot) return;

                // triple equals  ensures type and value match. Makes carrot visible.
                if (cnt === 1) { boot.style.display = 'flex'; boot.style.opacity = '1'; }                                

                // On repeat draws, update badge on the FIRST occurrence of this origIdx
                // i.e. dont animate this carrot but just toggle the badge on first occurence. firstSlot is the ind and is checked to be non null
                var firstSlot = document.getElementById('carrot-boot-' + firstPos[origIdx]);
                if (cnt > 1 && firstSlot) {
                  var badge = firstSlot.querySelector('.count-badge');
                  // make badge display object if not already there
                  if (!badge) {
                    badge = document.createElement('div');
                    badge.className = 'count-badge';
                    badge.style.cssText = 'position: absolute; top: 0; right: 0; background: #7c5cbf; color: white; font-size: 9px; font-weight: bold; border-radius: 8px; padding: 1px 4px; line-height: 1.4;';
                    firstSlot.style.position = 'relative';
                    firstSlot.appendChild(badge);
                  }
                  // output new tick with transition lag
                  badge.textContent = 'x' + cnt;
                  badge.style.transition = 'none';
                  badge.style.transform = 'scale(1.5)';
                  setTimeout(function(b) {
                    b.style.transition = 'transform 0.15s';
                    b.style.transform = 'scale(1)';
                  }, 30, badge);
                }

                // Un-highlight previous orig in sample 
                if (i > 1) {
                  var prevOrig = document.getElementById('carrot-orig-' + indices[i-2]);
                  if (prevOrig) {
                    prevOrig.style.filter      = 'none';
                    prevOrig.style.outline     = 'none';
                    prevOrig.style.borderRadius = '';
                    prevOrig.style.opacity     = '1';
                  }
                }

                // Highlight current orig in sample
                var origEl = document.getElementById('carrot-orig-' + indices[i-1]);
                if (origEl) {
                  origEl.style.opacity      = '1';
                  origEl.style.filter       = 'brightness(2) drop-shadow(0 0 8px white)';
                  origEl.style.outline      = '2px solid white';
                  origEl.style.borderRadius = '6px';
                }

                // Use live global speed; animate first n steps, then go instant, where n based on time, 10 * speed, with corresponding delays for total 10sec
                // Delay says that after first n, instant show rest Then we iterate after delay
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
  
  # returns what to put as text in the 2nd panel 
  ordinal <- function(n) {
    suffix <- if (n %% 100 %in% 11:13) "th"
    else if (n %% 10 == 1) "st"
    else if (n %% 10 == 2) "nd"
    else if (n %% 10 == 3) "rd"
    else "th"
    paste0(n, suffix)
  }
  
  # for the 1st panel. if not pressed (active), default text, otherwise fire off uiOutput
  output$section1_ui <- renderUI({
    if (!sample_active()) {
      div(class = "section-panel",
          h3("Sample of Carrot Lengths"),
          p("Press 'Sample Carrots' to generate a sample. Numbers displayed represent the carrot lengths in centimetres (cm).")
      )
    } else {
      div(class = "section-panel",
          h3("Sample of Carrot Lengths"),
          uiOutput("sample_stats"),
          uiOutput("sample_plot")
      )
    }
  })
  
  output$sample_stats <- renderUI({
    req(sample_active())
    fn <- switch(current_estimator(), "mean" = mean, "median" = median, "minimum" = min)
    m  <- round(fn(sample_data()), 2)
    tagList(
      tags$p(style = "color: #7c5cbf; font-size: 15px; margin-bottom: 12px;",
             paste0("Sample ", tools::toTitleCase(current_estimator()), ": ", m)),
      tags$p(style = "color: #7c5cbf; font-size: 15px; margin-bottom: 12px;",
             paste0("Sample size: ", length(sample_data())))
    )
  })
  
  # for 2nd panel, same idea, fires off either consolidated (end) or bootstrap (animation)
  output$section2_ui <- renderUI({
    if (!single_bootstrap_active()) {
      div(class = "section-panel",
          h3("Bootstrap Sample"),
          p("Press 'Generate 1 Bootstrap Sample' to sample with replacement from the original sample, or press 'Generate 1000 Bootstrap Samples' to sample with replacement 1000 times from the original sample.")
      )
    } else {
      fn <- switch(current_estimator(), "mean" = mean, "median" = median, "minimum" = min)
      m <- round(fn(last_bootstrap_indices()$values), 2)
      div(class = "section-panel",
          h3(paste0(ordinal(bootstrap_display_count()), " Bootstrap Sample")),
          tags$div(
            style = "display: flex; justify-content: space-between; align-items: center;",
            tags$p(
              id = "bootstrap-mean",
              #opacity is set as 0 (not visible) until animation done firing
              style = paste0(
                "color: #7c5cbf; font-size: 15px; margin-bottom: 4px; transition: opacity 0.5s; opacity: ",
                if (consolidated_active()) "1" else "0", ";"
              ),
              paste0("Bootstrap ", tools::toTitleCase(current_estimator()), ": ", m)
            ),
            if (consolidated_active()) tags$button(
              id = "history_btn", "History",
              style = "padding: 4px 10px; border-radius: 6px; background-color: #e8e0f5; color: #7c5cbf; border: 1px solid #7c5cbf; font-size: 15px; font-family: Georgia, serif; cursor: pointer;"
            )
          ),
          tags$p(style = "color: #7c5cbf; font-size: 15px; margin-bottom: 12px;",
                 paste0("Sample size: ", length(sample_data()))
          ),
          if (consolidated_active()) uiOutput("consolidated_plot") else uiOutput("bootstrap_plot")
      )
    }
  })
  
  # the end state of 2nd panel after animation
  output$consolidated_plot <- renderUI({
    # first, ensure that the data exist, or dont fire
    req(last_bootstrap_indices())
    idx    <- last_bootstrap_indices()$indices
    counts <- table(idx)
    max_val <- 2 * isolate(input$true_average)
    max_px  <- 50
    
    # gets each unique carrot and sort in ascending order 
    unique_idx <- as.integer(names(counts))
    unique_idx <- unique_idx[order(sample_data()[unique_idx])]
    
    #exact same carrot_divs as before in cand_plot but only iterates over unique carrots, adding counters when count > 1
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
          style = "font-size: 13px; font-weight: bold; color: #2d2a24;",
          round(h, 2)
        )
      )
    })
    
    grid_id <- "consol-grid"
    carrot_grid(grid_id, carrot_divs)
  })
  
  output$history_list <- renderUI({
    n <- bootstrap_count()
    if (n == 0) {
      return(tags$p(style = "color: #6b6459; font-size: 13px;",
                    "No bootstrap draws yet."))
    }
    fn   <- switch(current_estimator(), "mean" = mean, "median" = median, "minimum" = min)
    vals <- round(sapply(bootstrap_samples()[seq_len(n)], fn), 2)
    tags$ol(
      style = "padding-left: 20px; color: #6b6459; font-size: 13px; line-height: 1.8; margin: 0;",
      lapply(rev(seq_len(n)), function(i) {
        tags$li(paste0("Draw ", i, ": ", vals[i]))
      })
    )
  })
  outputOptions(output, "history_list", suspendWhenHidden = FALSE)
  
  # governs display in 3rd panel, first the default text then actual plot
  output$section3_ui <- renderUI({
    pop_stat <- switch(current_estimator(),
                       "mean"    = isolate(input$true_average),
                       "median"  = isolate(input$true_average),
                       "minimum" = 0
    )
    fn <- switch(current_estimator(), "mean" = mean, "median" = median, "minimum" = min)
    if (!bootstrap_active()) {
      div(class = "section-panel",
          h3("Bootstrap Means")      )
    } else {
      div(class = "section-panel",
          tags$div(
            style = "display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #d4cdbf; padding-bottom: 10px; margin-bottom: 16px;",
            h3(style = "margin: 0; border: none; padding: 0;", "Bootstrap Distribution"),
            
            # makes the toggle in top right within header (custom) composed of 
            # hidden checkbox, with opacity 0, but is underlying R object
            # styled track (background - pill) and thumb (circle that moves) with CSS that control what happen wehn pressed/toggled
            if (bootstrap_active()) tags$label(
              style = "display: flex; align-items: center; gap: 8px; font-size: 15px; color: #6b6459; cursor: pointer;",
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
            ),
            
            #same toggle as above
            if (bootstrap_active()) tags$label(
              style = "display: flex; align-items: center; gap: 8px; font-size: 15px; color: #6b6459; cursor: pointer;",
              tags$div(
                style = "position: relative; width: 36px; height: 20px; flex-shrink: 0;",
                tags$input(
                  type  = "checkbox",
                  id    = "toggle_ci",
                  style = "opacity: 0; width: 0; height: 0; position: absolute;",
                  checked = if (show_ci()) NA else NULL
                ),
                tags$div(
                  class = "toggle-track-ci",
                  style = paste0(
                    "position: absolute; top: 0; left: 0; right: 0; bottom: 0;",
                    "background-color: ", if (show_ci()) "#7c5cbf" else "#d4cdbf", ";",
                    "border-radius: 20px; transition: background 0.2s; cursor: pointer;"
                  )
                ),
                tags$div(
                  class = "toggle-thumb-ci",
                  style = paste0(
                    "position: absolute; top: 3px; left: 3px;",
                    "width: 14px; height: 14px; background: white;",
                    "border-radius: 50%; transition: transform 0.2s; pointer-events: none;",
                    "transform: ", if (show_ci()) "translateX(16px)" else "translateX(0)", ";"
                  )
                )
              ),
              "95% Plausible Range"
            )
          ),
          #display the number of samples
          tags$p(style = "color: #7c5cbf; font-size: 15px; margin-bottom: 12px;",
                 paste0(length(computed_means()), " bootstrap samples")
          ),
          # the plot call is fired, and then the legend is rendered separately beneath
          if (bootstrap_count() > 0) tagList(
            plotOutput("bootstrap_hist", height = "250px"),
            tags$div(
              style = "display: flex; gap: 24px; margin-top: 10px; font-size: 15px; flex-wrap: wrap;",
              tags$div(
                style = "display: flex; align-items: center; gap: 8px;",
                tags$div(style = "width: 24px; border-top: 4px dashed #E69F00;"),
                tags$span(style = "color: #6b6459;",
                          paste0("Mean of Bootstrap ", tools::toTitleCase(current_estimator()), "s: ", round(mean(computed_means()), 2))
                )
              ),
              tags$div(
                style = "display: flex; align-items: center; gap: 8px;",
                tags$div(style = "width: 24px; border-top: 2px dotted #CC79A7;"),
                tags$span(style = "color: #6b6459;",
                          paste0("Population ", tools::toTitleCase(current_estimator()), ": ", round(pop_stat, 2))
                )
              ),
              tags$div(
                style = "display: flex; align-items: center; gap: 8px;",
                tags$div(style = "width: 24px; border-top: 3px dashed #56B4E9;" ),
                tags$span(style = "color: #6b6459;",
                          paste0("Sample ", tools::toTitleCase(current_estimator()), ": ", round(fn(isolate(sample_data())), 2))
                )
              ),
              if (show_ci()) tags$div(
                style = "display: flex; align-items: center; gap: 8px;",
                tags$div(style = "width: 24px; border-top: 3px dashed #E69F00;"),
                tags$span(style = "color: #6b6459;",
                          paste0("95% Plausible Range: [",
                                 round(quantile(computed_means(), 0.025), 2), ", ",
                                 round(quantile(computed_means(), 0.975), 2), "]")
                )
              )
            )
          )
      )
    }
  })
  
  # outputs the actual histogram plot
  output$bootstrap_hist <- renderPlot({
    # guards if no means yet (but will plot with 1)
    req(bootstrap_count() > 0)
    means     <- computed_means()

    pop_stat <- switch(isolate(current_estimator()),
                       "mean"    = isolate(input$true_average),
                       "median"  = isolate(input$true_average),
                       "minimum" = 0
    )
    fn <- switch(isolate(current_estimator()), "mean" = mean, "median" = median, "minimum" = min)
    # control bin width through sample max/min. and get histogram bin values
    samp_min  <- floor(min(means, mean(means), pop_stat, fn(isolate(sample_data()))))
    samp_max  <- ceiling(max(means, mean(means), pop_stat, fn(isolate(sample_data()))))
    bin_width <- switch(isolate(current_estimator()),
                                     "mean"    = (samp_max - samp_min) / 40,
                                     "median"  = (samp_max - samp_min) / 20,
                                     "minimum" = (samp_max - samp_min) / 20
    )
    h_info <- hist(means, plot = FALSE, breaks = seq(samp_min, samp_max, by = bin_width))
    
    # make the curve for the true sampling dist with formula (from uniform)
    true_mean <- isolate(input$true_average)
    true_max  <- 2 * true_mean
    n_samp    <- length(isolate(sample_data()))
    clt_sd    <- (true_max / sqrt(12)) / sqrt(n_samp)
    x_seq <- seq(switch(isolate(current_estimator()), "minimum" = 0, samp_min), samp_max, length.out = 300)
    
    # plot max based on hist and curve
    y_curve <- switch(isolate(current_estimator()),
                      "mean"    = dnorm(x_seq, mean = true_mean, sd = clt_sd),
                      "median"  = { k <- ceiling(n_samp / 2); dbeta(x_seq / true_max, k, n_samp - k + 1) / true_max },
                      "minimum" = n_samp * (1 - x_seq / true_max)^(n_samp - 1) / true_max
    )
    y_max <- max(h_info$density, y_curve) * 1.2
    
    # make the histogram manually
    par(bg = "#ede8de", mar = c(4, 4, 1, 1))
    hist(means,
         col      = adjustcolor("#7c5cbf", alpha.f = 0.3),
         border   = "#f5f0e8",
         main     = "",
         xlab     = paste0("Bootstrap ", tools::toTitleCase(isolate(current_estimator()))),
         ylab     = "Density",
         col.lab  = "#6b6459",
         col.axis = "#6b6459",
         xaxt = 'n',
         breaks   = seq(samp_min, samp_max, by = bin_width),
         xlim     = c(samp_min, samp_max),
         ylim     = c(0, y_max),
         freq     = FALSE
    )
    # add segments for means
    segments(x0 = round(mean(means), 2),                  y0 = 0, y1 = y_max, col = "#E69F00", lwd = 6, lty = 2)
    segments(x0 = round(pop_stat, 2),  y0 = 0, y1 = y_max, col = "#CC79A7", lwd = 4, lty = 3)
    segments(x0 = round(fn(isolate(sample_data())), 2), y0 = 0, y1 = y_max, col = "#56B4E9", lwd = 2, lty = 3)
    
    # show plausble range if toggled on. same colour sas mean of sample means
    if (show_ci()) {
      ci <- quantile(means, c(0.025, 0.975))
      segments(x0 = ci[1], y0 = 0, y1 = y_max, col = "#E69F00", lwd = 2, lty = 2)
      segments(x0 = ci[2], y0 = 0, y1 = y_max, col = "#E69F00", lwd = 2, lty = 2)
      #shades in the region with slight hue
      rect(xleft = ci[1], xright = ci[2], ybottom = 0, ytop = y_max,
           col = adjustcolor("#E69F00", alpha.f = 0.15), border = NA)
    }
    
    # show the sampling dist curve if toggled
    if (show_clt_curve()) {
      lines(x_seq, y_curve,
            col = adjustcolor("#2d2a24", alpha.f = 0.5), lwd = 2, lty = 1)
    }
    
    # manually set ticks (10ish equidistant)
    tick_at <- pretty(c(samp_min, samp_max), n = 10)
    axis(1, at = seq(samp_min, samp_max, by = 1), labels = FALSE, tck = -0.02, col = "#6b6459")
    axis(1, at = tick_at, labels = TRUE, tck = -0.04, col = "#6b6459", col.axis = "#6b6459")
  }, bg = "#ede8de")
  
  output$sample_plot    <- candy_plot(sample_data, fly_in = TRUE)
  output$bootstrap_plot <- candy_plot(last_bootstrap_indices, animate = TRUE)
  
}

shinyApp(ui = ui, server = server)