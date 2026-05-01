---
name: presentation-maker-skill
description: This skill makes a short presentation, in PDF slides of a conversation that has just taken place.  Trigger with a phrase like 'summarize this conversation into a slide deck', or 'make a pdf of what we've just discussed'

---

# Make Presentation From Conversation
## When to use
This skill should be used when we have had a conversation and I want to summarize it into notes in a slide deck for future use.  

If the context is empty and we've had no conversation at all so far, just stop and tell me that there's nothng to summarize.


## What to do
Look at the conversation that has just taken place between us.  Your task is to summarize this conversation into a slide deck for future use.

Your output should a PDF file of slides.  Do not make any other format.

The slides should be formatted in dimensions of a 16:9 presentation.  Do not make a document in a page like A4 or US letter.

The content of the slides should be note form, do not write exccesive content.

As the slides will be read some time in the future, give an overview at the beginning of what it's about.

After this the slide deck should give notes on each of the main topics of conversation that we've had here.

If we discussed a topic in detail, or something needed clarification, that makes it an important point, so make sure you include detail on it.

Create diagrams for easy reading of the slide if appropriate.

Include a section on references with links to documents, code repos, projects or similar that we have discussed.

Don't make stuff up.

Your task is finished when you've written the PDF slide deck to file.  

Clean up after yourself, only leave the PDF file behind.  If you made other temporary files, delete them.

Tell me where you placed the pdf file so that I can easily find it.