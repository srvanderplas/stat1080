# Stat 1080 Personal Data Collection Project

This semester, you will be collecting personal data about yourself and your life.
This assignment will give you experience with the data science life cycle, 
beginning with data collection.
This project is inspired by [Nicholas Felton’s annual data reports](https://feltron.com/FAR14.html), where he summarized aspects of his life using personal data.


## Proposal Stage

In this assignment, you will propose the data you plan to collect about yourself over at least 8 weeks.
Be creative but realistic -- avoid burdensome tracking and do not record illegal or explicit activity.

Consider things that may happen -- e.g. injury or illness which disrupts your gym routine or makes a certain activity impossible to complete. It is fine to track these variables, but make sure you also have 3 "safe" variables that will not be disrupted by injury or illness.

Follow the best practices for spreadsheet organization outlined at the end of [IDS 1 Chapter 6](https://rafalab.dfci.harvard.edu/dsbook-part-1/R/importing-data.html#organizing-data-with-spreadsheets).

You may find it helpful to structure your data collection using an app or program. Some of the following are frequently recommended for integrate reminders, data collection, and habit tracking into your tech workflow.

- Habitica (RPG + habit tracker), 
- Toggl (Android), 
- Momentum (iOS), 
- Notion (iOS, Android, macOS, and Windows)
- Obsidian (cross-platform), also includes note-taking functions. Come talk to me if you are curious (this is what I use for notes and project planning) or check out https://www.reddit.com/r/ObsidianMD/ for workflows and add-ons. 

### Proposal requirements

- Track at least three distinct variables, with at least one recorded manually.
    - Automatic examples: data from a phone or watch (e.g., pulse).
    - Manual examples: daily study hours or body weight logged in a spreadsheet or app by typing numbers in.
- Collect at least 30 non-zero measurements of at least three variables. 
    - If something can be logged daily, do so; if it is something that you only do 3x a week, then you need to collect data over 10 weeks to collect 30 observations. 
    - Ideally, you will have 8 weeks * 7 days of daily observations = 56 observations. 
    - Your ability to see actual trends depends on the amount of data you collect -- based on Fall 2026 student recommendations, I highly recommend tracking things daily and tracking items which are likely to not be zero (e.g. if you don't drink caffeine frequently, don't track caffeine consumption). 
- At least one variable must be quantitative (numeric). Others may be qualitative (categorical, either ordered or unordered). 
    - If you track qualitative variables, you should map out all possible categories at the start of the project. 
    - If there is an ordering within categories (e.g. low, med, high), specify that as well. Tracking e.g. mood tends to be tricky unless you pre-specify the different options available. 
    - If you are tracking time, I recommend tracking it in minutes, not hours and minutes. 
    - If you are tracking e.g. when you go to sleep each night, I suggest recording the data using military time -- this will make it *much* easier to read the data in correctly. If you are tracking something which can occur on different days, you may want to include both the date and the hour/minute information, in e.g. `YYYY-MM-DD HH:mm:ss` format. (This suggestion added after Fall 2026 based on snags encountered in the data input process.)

- Explain why you chose these variables. What do you hope to understand better using this analysis?

- Outline a plan to ensure consistent tracking. What steps will you take to ensure that data is recorded accurately? What methods will you use to transfer the data from an application to your spreadsheet? How will you ensure that you do not lose data?


### Proposal Grading
This assignment is all-or-nothing. 
Your proposal must be accepted before you can proceed with your analysis.

Incomplete proposals must be resubmitted with a 50% deduction to the final score. 
Resubmissions are due within 10 days of the initial submission being graded and returned to you.


### Proposal Submission

1. Rename lastname_firstname.qmd to be your last name and first name, separated by an underscore. There should be no spaces in the file name.

2. Fill in the Introduction section of the qmd file, addressing each of the red comments in turn. Your responses should be in full sentences.

3. Replace the bulleted list with a list of your own variables. For each variable, describe the type and units (quantitative) or categories (qualitative) you will use.

4. Create a spreadsheet for data recording, or modify the spreadsheet included in the data folder of this zip file. Make sure that you can export your data as a CSV file. Also, check that your variable names do not have spaces in them; it is better to use underscores (_) instead so that the names read into R successfully. 

Introduction: List your variables, types (quantitative/qualitative), and units.

Motivation: In 1–2 paragraphs, explain why you chose these variables.

Methodology: Describe how you’ll measure each variable (automatic vs. manual), how data will be extracted (e.g., export to CSV), and the planned start and end dates (≥8 weeks).


## Check-In 1

You will need to certify that you are collecting data as planned. This check-in functions as a reminder/self-check.


## Summary Statistic Calculations

Fill in the Variable Summaries section of the quarto template. 

This submission will require that you have the following:

- At least 20 data points for each variable
- Data exported to a CSV file in the proper location (the `data/` subfolder)
- R Code to read in your data and ensure that it is the correct data type (e.g. date time variables should be read in as date time data).
- Summary statistics (mean, median, range, standard deviation for quant variables, frequency tables for qualitative variables, % missing for all variables) computed and nicely displayed for each variable. These should be computed with R code and displayed using a table or other visual display. 
- A reflection/explanation of what the summary statistics tell you about each variable (this will change when you update your report before it is submitted). 

Think of this as a draft and a chance to do some work on your project well before the end of the semester crunch. 
You will get feedback on your code to read data in, your project organization (data formatting), and your summary statistic calculation and interpretation. 

I may also run your data through some basic data fabrication tests and provide the results in my feedback. 

## Visualizations

Fill in the Visuals section of the quarto template.

This submission will require that you have the following:

- At least 30 data points 
- Data exported to a CSV file in the proper location (the `data/` subfolder)
- R Code to read in your data and ensure that it is the correct data type (e.g. date time variables should be read in as date time data).
- A time-series plot showing your data values over time
- A scatterplot or violin plot (with multiple violins/categories) showing a bivariate relationship between variables. This cannot be a time-series plot. 
- Captions for each plot describing the plot type, variable mappings, and main finding.
- Draft Commentary for each plot discussing the conclusions which might result from each plot, and the implications. 

You will get feedback on your plots and interpretation, and suggestions for improvements you can make to your data visualizations.

## Spreadsheet

This submission will require that you have a spreadsheet that meets the following criteria:

- Exported as a CSV file
- All columns have variables without spaces or special characters (`_` is acceptable)
- Data is formatted consistently across rows within a single column
- At least 30 observations of most variables (excepting variables which are recorded <5 days a week)

You will get feedback on your data organization and formatting. 

## Statistical Analysis

Fill in the Models section of the quarto template. 

This submission will require that you conduct a statistical test (t-test or linear regression). 

- Describe the motivation for the test -- what do you hope to find out?
- Identify the null and alternative hypotheses, and state them in words and/or symbols. 
- Conduct the test using R
- Interpret the results in the context of your data collection project, and evaluate the implications.

You will get feedback on the appropriateness of your test, your test set-up, code, and interpretation.

## Draft Report

Fill in the Conclusions section of the quarto template. 

This report check-in will ensure that you have at least drafted your project conclusion (assuming you've completed the other sections). 
You will get feedback on the project layout and file configuration (from me) and on the content of your report (from your peers).

## Final Report

This report is the final submission and should be fully polished.

## Presentation Slide

You will submit a single slide in landscape format showing your project results. Focus on visuals and keep words to a minimum. You will use this visual aid when you present on your project during the final exam period.

## Final Presentation

This takes place during the final exam period (See https://www.usu.edu/calendar/academic/, which has a link to the current semester final exam schedule). 
Each student will present a "lightning" talk of 1 minute in length discussing their project, using the submitted slide as a visual aid. 
Talk order will be published at least 12h before the final exam period. 
Students are expected to be present for the entire 2h final exam period.