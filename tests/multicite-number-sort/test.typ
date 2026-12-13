// A citation sorted by citation-number prints its numbers in ascending order, whatever the
// order of the keys: B and A are cited first (numbers 1 and 2), so C, B, A cite as [1, 2, 3].

#import "/lib.typ": csl-bibliography, init-csl, multicite

#let test-csl = ```xml
<?xml version="1.0" encoding="utf-8"?>
<style xmlns="http://purl.org/net/xbiblio/csl" class="in-text" version="1.0">
  <info>
    <title>Test numeric style, combined citation sorted by number</title>
    <id>test-numbers</id>
  </info>
  <citation>
    <sort><key variable="citation-number"/></sort>
    <layout prefix="[" suffix="]" delimiter=", ">
      <text variable="citation-number"/>
    </layout>
  </citation>
  <bibliography>
    <layout>
      <text variable="citation-number" prefix="[" suffix="] "/>
      <text variable="title"/>
    </layout>
  </bibliography>
</style>
```.text

#let test-bib = ```bib
@book{c, title = {C Title}, author = {Smith, John}, year = {2021}}
@book{a, title = {A Title}, author = {Jones, Mary}, year = {2021}}
@book{b, title = {B Title}, author = {Brown, Robert}, year = {2021}}
```.text

#show: init-csl.with(test-bib, test-csl)

@b @a

#multicite("c", "b", "a")

#csl-bibliography()
