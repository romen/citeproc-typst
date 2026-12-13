// A numeric style whose bibliography is sorted (here by title) numbers its entries in that
// order, and citations must use the same numbers: C, A, B cite as [3], [1], [2].

#import "/lib.typ": csl-bibliography, init-csl

#let test-csl = ```xml
<?xml version="1.0" encoding="utf-8"?>
<style xmlns="http://purl.org/net/xbiblio/csl" class="in-text" version="1.0">
  <info>
    <title>Test numeric style with a sorted bibliography</title>
    <id>test-numbers</id>
  </info>
  <citation>
    <sort><key variable="citation-number"/></sort>
    <layout prefix="[" suffix="]" delimiter=", ">
      <text variable="citation-number"/>
    </layout>
  </citation>
  <bibliography>
    <sort><key variable="title"/></sort>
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

@c @a @b

#csl-bibliography()
