# Are Some Pitchers Just Unlucky? Analyzing ERA vs FIP to start the 2026 MLB Season

## Overview

This project explores a simple but important question in modern baseball analytics: **are some pitchers performing worse than they actually deserve to?**

To answer that, I used two key pitching metrics (ERA & FIP) and examined whether a pitcher's BABIP can help explain the gap between them.

## Metrics Explained

- **ERA (Earned Run Average)** - the traditional measure of a pitcher's performance. Includes outcomes that may be outside a pitcher's control, like defense and luck on balls in play.
- **FIP (Fielding Independent Pitching)** — strips out defense and focuses only on what a pitcher controls: strikeouts, walks, and home runs. Often considered a better measure of true talent.
- **Luck Gap (ERA - FIP)** — the difference between the two. A positive value means a pitcher's ERA is *higher* than their FIP, suggesting they've been pitching better than their ERA indicates.
- **BABIP (Batting Average on Balls In Play)** — measures how often balls put in play against a pitcher fall for hits. The league average hovers around .300. A high BABIP often signals bad luck rather than bad pitching.

## Visualizations

### 1. Most Unlucky Pitchers (ERA - FIP Rankings)
A bar chart ranking pitchers by their Luck Gap (ERA - FIP) for the 2026 MLB regular season, minimum 40 innings pitched. Jesús Luzardo stands out as a significant outlier, with a gap well above the rest of the group.

### 2. BABIP vs. Luck Gap (Scatter Plot)
A scatter plot examining whether a high BABIP correlates with a pitcher being "unlucky", whether that is bad luck on balls in play are driving the ERA-FIP gap. I included a linear regression line to show the overall trend.

## Key Findings

- **Jesús Luzardo** is the clearest example of an unlucky pitcher in 2026, posting a Luck Gap of nearly 3 runs, which far ahead of anyone else in the sample.
- There is a **positive relationship between BABIP and the Luck Gap**, supporting the idea that pitchers allowing more hits on balls in play tend to have higher ERAs relative to their FIP.
- Pitchers like **Logan Webb, Carmen Mlodzinski, and Michael Lorenzen** also appear to be outperforming their ERAs based on FIP.

## Tools & Data

- **Language:** R
- **Packages:** `tidyverse` & `ggrepel`
- **Data Source:** [Baseball Reference / Stathead](https://www.baseball-reference.com)
- **Season:** 2026 MLB Regular Season | Min. 40 Innings Pitched

*Built as part of a sports analytics portfolio*
