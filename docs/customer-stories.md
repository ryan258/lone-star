# Customer stories

Keep the general shop review in hugo.toml. Jeff should confirm the exact job, the wording, the public name and permission to pair the quote with its photographs before adding a customer story. A similar-looking door is insufficient to identify the job.

Add this block at the end of the matching project's TOML front matter in content/work/<project>/index.md, just before the closing +++.

```toml
[story]
approved = false
quote = ""
author = ""
```

Enter only the approved public text and attribution. Set approved to true when Jeff confirms the match and publication permission. Leave contact details and consent records outside the website. Remove the block to withdraw the quote. A missing approval, author or quote hides the entire story.

The About page uses the shop review until specific projects are confirmed. Jeff's own background belongs in content/about.md in place of the preview prompt. Ask him what he built first, who it was for and why he chose the Lone Star name.

The comparison guide in content/door-guide.md references photos by filename. Keep the matching names unique across projects. If a photo changes, check both the caption and alt text against the new image.
