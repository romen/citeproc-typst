// auto-links (default: true) links DOI, URL, PMID, and PMCID in bibliography entries (issue #7).
// Links are underlined here so the reference image shows them; the affixes stay outside the link.

#import "/lib.typ": csl-bibliography, init-csl, nocite

#let test-csl = ```xml
<?xml version="1.0" encoding="utf-8"?>
<style xmlns="http://purl.org/net/xbiblio/csl" class="in-text" version="1.0">
  <info>
    <title>Test auto-links</title>
    <id>test-auto-links</id>
  </info>
  <citation>
    <layout><text variable="citation-number"/></layout>
  </citation>
  <bibliography>
    <sort><key variable="title"/></sort>
    <layout>
      <text variable="title" suffix=". "/>
      <text variable="DOI" prefix="doi: " suffix=". "/>
      <text variable="URL" prefix="Available: "/>
    </layout>
  </bibliography>
</style>
```.text

#let test-bib = ```bib
@article{doi,
  title = {A paper with a DOI},
  author = {Smith, John},
  journal = {Journal},
  year = {2021},
  doi = {10.1000/xyz123},
}
@misc{url,
  title = {B page with a URL},
  author = {Jones, Mary},
  year = {2021},
  url = {https://example.org/page},
}
```.text

#show link: underline
#show: init-csl.with(test-bib, test-csl)

#nocite("*")
#csl-bibliography()
