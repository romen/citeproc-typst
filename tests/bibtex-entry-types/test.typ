// BibTeX entry types listed as supported in the README reach the style with a CSL type:
// proceedings -> book, booklet -> pamphlet, manual -> report, unpublished -> manuscript.
// Each entry prints the CSL type it was given.

#import "/lib.typ": csl-bibliography, init-csl, nocite

#let test-csl = ```xml
<?xml version="1.0" encoding="utf-8"?>
<style xmlns="http://purl.org/net/xbiblio/csl" class="in-text" version="1.0">
  <info>
    <title>Test CSL type of BibTeX entries</title>
    <id>test-bibtex-entry-types</id>
  </info>
  <citation>
    <layout><text variable="citation-number"/></layout>
  </citation>
  <bibliography>
    <sort><key variable="title"/></sort>
    <layout>
      <text variable="title" suffix=": "/>
      <choose>
        <if type="book"><text value="book"/></if>
        <else-if type="pamphlet"><text value="pamphlet"/></else-if>
        <else-if type="manuscript"><text value="manuscript"/></else-if>
        <else-if type="report"><text value="report"/></else-if>
        <else><text value="other"/></else>
      </choose>
    </layout>
  </bibliography>
</style>
```.text

#let test-bib = ```bib
@proceedings{proc,
  title = {A Proceedings},
  editor = {Smith, John},
  year = {2021},
}
@booklet{bklt,
  title = {B Booklet},
  author = {Jones, Mary},
  year = {2021},
}
@manual{man,
  title = {C Manual},
  author = {Brown, Robert},
  year = {2021},
}
@unpublished{unp,
  title = {D Unpublished},
  author = {Davis, Alice},
  year = {2021},
  note = {Manuscript},
}
```.text

#show: init-csl.with(test-bib, test-csl)

#nocite("*")
#csl-bibliography()
