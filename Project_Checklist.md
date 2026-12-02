---
title: Project Checklists
lang: en
---

The following checklists provide your team with an expanded listing of all elements necessary in your group project. You can keep track of what you have and have yet to complete by editing this file and placing an x inside of the square brackets at the start of each item (i.e., [x]).

## Initial Tasks for the Course Project
- [ ] Checkpoint #1
  - [ ] Form a team with 2 other individuals in your section of Stat 184. (Teams should be 3 people; some allowances may be made for 2- or 4-person teams only with the explicit permission of the instructor.)
  - [ ] Complete the team contract form.
  - [ ] Submit your team's contract to your instructor, completing CP #1.
- [ ] Read through the Project Context and Guidelines.
- [ ] Read through the Project Checklists (this document).
- [ ] Checkpoint #2
  - [ ] Brainstorm what you're interested in exploring and look for potential data sources. (See the [Data and Topics](#data-and-topics) for resources.)
  - [ ] Locate appropriate data sources for your project. See the [Data Requirements](#data-requirements) section for important restrictions.
  - [ ] Complete the CP #2 assignment in MyOpenMath; be sure to talk with your instructor to get the code.
- [ ] Checkpoint #3
  - [ ] Create a repo using the template repo. Name your repo `CP_Name1_Name2_Name3` where `Name#` is replaced with the names of each team member.
  - [ ] The owner of the repo should be the `Stat184-Fall2026` organization. 
  - [ ] Make sure that each team member has access to the repo.
  - [ ] Complete the CP #3 assignment in MyOpenMath; be sure to talk with your instructor to get the code.

## Planning
- [ ] Follow and apply the principles and elements of Open Science as well as PCIP.
- [ ] Create (and update) a detailed plan for your project.
  - [ ] Be sure to identify the three required products: [EDA Report](#eda-report), [GitHub Repo](#github-repo), and [Work-in-Progress Presentation](#work-in-progress-presentation).
  - [ ] Incorporate details on who taking the lead role on each part.
  - [ ] Incorporate details on who is going to be reviewing other's work at different stages.
  - [ ] Incorporate details on how you'll use version control.
- [ ] Place a copy of your plan in your repo.

<mark>Reminder:</mark> you may not use any generative AI tools (including agents) to prepare, critique, improve, finalize, etc. your plan, in part or in whole.

## Coding/Executing Tasks
- [ ] Check your data and perform any necessary data tidying, wrangling, and cleaning.
- [ ] Make sure that all code chunks have headers that include who was the lead code writer and who reviewed the code.
- [ ] All code should be written according to a Style Guide of your choice. List this Style Guide as a code comment in your first code chunk.
  - [ ] *Each* team member must take the lead role for at least two code chunks and be the reviewer for each other member.
- [ ] Conduct Exploratory Data Analysis
  - [ ] Prepare a reproducible report; see the [EDA Report Checklist](#eda-report) for more details.
  - [ ] Create multiple data visualizations (tables and figures) that assist both the team and readers in understanding the data.
    - [ ] Data visualizations should show a variety of your skills and geometries.
    - [ ] *Each* team member should be the main author behind __at least one__ professional looking table (__not__ a raw data table).
    - [ ] *Each* team member should be the main author behind __at least one__ professional looking plot/graph. The plots/graphs should not all be the same kind of plot/graph.
- [ ] Use GitHub appropriately; see the [GitHub Repo Checklist](#github-repo) for more details.


<mark>Reminder:</mark> you may NOT use any generative AI tools (including agents) to prepare, write, debug, improve, etc. any of your code, nor may you use any generative AI tools (including agents) to interface with your GitHub repository for this project.

## EDA Report

The primary product your team must produce is a reproducible Exploratory Data Analysis Report for your selected data. The following checklist highlights what all your team must include in this report.

- [ ] The report must leverage Quarto and result in a rendered, professional looking PDF.
- [ ] Sections of the Report
  - [ ] Introduction: Set the stage for your analysis, explain your interest in the data (e.g., answer "why these data?"), and why the reader might want to also be interested in this work.
  - [ ] Data Provenance: explain as fully as possible answers to the following questions for *every* data set your team uses:
    - Who collected the data?
    - Who/what are the cases in the data?
    - When were the data collected?
    - Where where the data collected?
    - Why were the data collected? That is, what was the original purpose for collecting these data?
    - How were the data collected?
    - What is fully reference/citation information for these data?
  - [ ] Explain how the data satisfy both the FAIR and CARE principles and/or fall short of satisfying these principles.
  - [ ] Describe what case attributes you'll focus your analysis on (mention if they are originally part of your data or if you created them out of other case attributes in your data).
  - [ ] Your Analysis and Narrative: this is where you'll have your various tables and plots/graphs and have your narrative text that should enhance someone's understanding of the data and what we can learn from the data.
  - [ ] Discussion: your team should end your report with a synthesis of your prior narrative and include suggestions for where you might want to go next with any analyses and hypotheses (i.e., suggestions for future work).
  - [ ] An Author Contribution section where you list who did what. Draw on the [Contributor Role Taxonomy](https://credit.niso.org/) to help you.
  - [ ] References section: You should properly cite any work you reference (including data) according to your choice of citation style. We've included files for APA7 and MLA9 as part of this template. If you want to use a different citation style, you will need download the CSL file from the [Zotero Style Respository](https://www.zotero.org/styles/) and include it in your team's repo.
  - [ ] genAI Disclosure: if your team used genAI to generate alt text or long descriptions for any plot/graph, you must disclose and properly site that usage in this section. For *each* usage, you must cite all of the following:
    - Details on the which GenAI tool you used, including version information.
    - Date of the usage
    - The exact prompts you used, including any follow up prompts.
    - The exact response text generated by the tool.
  - [ ] Code Appendix: Code should __only__ be found in a Code Appendix at the end for a PDF, not in the body of your report.
- [ ] The report should be well organized with section headings.
- [ ] Data visualizations should be appropriately sized--not too small and not too big.
  - [ ] Figures and Tables should have appropriate captions and appropriately cross-referenced in the body of your report.
  - [ ] All figures should have Alt Text set.
  - [ ] There should be narrative text helping readers to better understand what each visualization helps them to learn about the data and context.
- [ ] Your report should contain narrative text (beyond explaining tables and figures) that explains the overall data story and context, helping the reader make sense of what is going on. That is, take the reader on a journey.

<mark>Reminder:</mark> apart from helping you generate Alt Text/long desriptions, you may not use any generative AI tools (including agents) to prepare, critique, improve, finalize, etc. any part of your report.

## GitHub Repo

A second product your team must produce is an appropriate GitHub repository for your team's work. To this end, each team must ensure that their repo has evidence of all of the following:

- [ ] Have a proper README file for the repo.
- [ ] All files necessary to reproduce the team's analysis should be in the repo.
- [ ] The main branch should be fully up-to-date at time of submission.
- [ ] The team should use branches; there should be at least a main branch and one development ("dev") branch for each team member.
- [ ] Each member must have at least five (5) commits with appropriate subjects/messages.
- [ ] The team should use the Issues feature regularly and appropriately.
- [ ] The team should appropriately use Pull Requests to merge branches; one member should make the Pull Request while another should review and approve the request.

<mark>Reminder:</mark> you may NOT use any generative AI tools (including agents) to interface with your GitHub repository for this project.

## Work-in-Progress Presentation

A third product your team will produce is a __*short*__ presentation where you're team will share where you are in in your work. These presentations should be no more than 5 minutes in length.

- [ ] Presentation slides using Quarto and the provided template.
  - [ ] Briefly explain your context, what they are exploring.
  - [ ] Share one (1) larger insight or two (2) smaller sights your team has had so far (include any data visualizations).
  - [ ] Share one (1) challenge your team has encountered
- [ ] Ensure that you're presentation file is part of your project repo.

<mark>Reminder:</mark> you may NOT use any generative AI tools (including agents) to prepare, critique, improve, finalize, etc. any part of your presentation.

## Final Tasks for the Course Project
- [ ] Checkpoint #4
  - [ ] Give your Work-in-Progress Presentation
  - [ ] Each member must be present and contribute to the presentation.
- [ ] Checkpoint #5
  - [ ] Individually, each person must provide peer feedback AND be good audience members (practicing professionalism) for all group's presentations.
- [ ] Checkpoint #6
  - [ ] Finalize your work and render your final __PDF__.
  - [ ] Proof read your work; fix any issues and re-render.
  - [ ] Make sure that your project repo is fully up-to-date and has all necessary files on the `main` branch.
  - [ ] Upload your rendered PDF to the appropriate submission portal in Canvas by the deadline.
  - [ ] On your Canvas submission, include a comment that contains the URL to your group's GitHub repo.
- [ ] Checkpoint #7
  - [ ] Each team member must complete their Peer & Self Evaluations for working together on this project. This will be an assignment in MyOpenMath and needs to be completed by the deadline.

