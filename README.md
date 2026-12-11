# Flexible Learning Bootstrapping Applet (prev. Grace's Candy Shop)

This is a repository that builds a Shiny App at [https://grcetmpk.shinyapps.io/bootstrap_dsci100/](https://shiny-apps.stat.ubc.ca/bootstrapping-carrots/)](https://shiny-apps.stat.ubc.ca/bootstrapping-carrots/).

This app was build for undergraduate studies at the University of British Columbia, with a focus on DSCI 100. 
The purpose is to provide a visual representation of the bootstrap sampling process, as an aid for lecture and lab activities. 

## App Details
The fictional context for this app is a gardener trying to estimate the average length of carrots in their garden, to ensure they are fully grown. 
Because the gardener doesn't want to ruin all their carrots in case they aren't ripe, they take a random sample. 
With this sample, they perform bootstrapping sampling to estimate how much their sample statistic would vary, in order to make a decision on pulling the carrots.

### App Walkthrough
note: additional details are in the 'Help' section of the app.
1. Set the Sample Size $n$ and Population Mean $\mu$ sliders to desired values. The underlying distribution is Uniform(0, $2\mu$).
2. Click 'Sample Carrots' to draw a random sample. These will fly in from our garden.
3. Click 'Generate 1 Bootstrap Sample' to resample (with replacement) from the sample generated in step 2. The animation will last for (10*animation speed) carrots. Each time this button is pressed, a new resample will be generated.
4. Click 'Generate 1000 Bootstrap Samples' to run many resamples at once. The 1000th resample will animate in the 'Bootstrap Sample' pane. Each previously generated bootstrap will be combined into an empirical bootstrap distribution (histogram) in the 'Bootstrap Means' tab. Each time this button is pressed, 1000 more resamples will be added to the histogram.
5. Click 'Reset' at any time to start over with a new sample of carrots.

### Additional Details
1. Select between Mean, Median and Minimum in the 'Estimator' dropdown. The selected estimator will be taken as the sample statistic from each resample, and applied to the histogram.
2. Toggle 'Animation Speed'. This control the speed of carrot animation. Note each animation runs for 10 seconds, the faster the speed, the more carrots animated.
3. View history of bootstrap sample statistics in the 'History' button on the 'Bootstrap Sample' pane.
4. Toggle 'Sampling Distribution' in 'Bootstrap Distribution' pane to get the true sampling distribution of Uniform(0, $2\mu$).
5. Toggle '95\% Plausible Range' in 'Bootstrap Distribution' pane to get the percentile interval between 2.5\% and 97.5\% based on the pre-existing bootstrap sample statistics.

## Running the App
There are no requirements to run the app on browser through a HTML link. But note that there may be issues with browser compatibility for the animations (e.g. FireFox). 

To run through R, or modify the code, clone this GitHub repo into a local drive. Additionally, ensure the [Shiny](https://shiny.posit.co/) package is installed.

```bash
git clone https://github.com/grcetmpk/Bootstrapping-applet.git
cd Bootstrapping-applet
```

```r
install.packages("shiny") # if needed 
```

The applet can be launched through RStudio. Alternatively, this can be run directly without cloning the repository.
```r
shiny::runGitHub("Bootstrapping-applet", "grcetmpk")
```

## Notes
1. Carrot animation when running on Chrome or Safari are functional, however may it may not work on Firefox (other browsers have not been tested).
2. Sample lab activity to pair with this app, along with results from beta testing can be found in the [documents](./documents).
3. Bootstrap sampling documents from various UBC courses can be found in [resources](./resources).

