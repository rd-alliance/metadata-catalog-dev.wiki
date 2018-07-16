---
title: "RDA Metadata Standards Catalog Working Group: Final Report"
author:
- Alex Ball
- Keith Jeffery
- Rebecca Koskela
date: 2018
bibliography: MSCWG-Final-Report.bib
---

# Executive summary {-}

TODO

# Summary of working group activity

## Problem addressed

## Goals

## Developing the requirements specification

## Developing the Catalog

# User Guide to the Catalog

## Consulting the Catalog

It is possible to look up records for metadata standards, profiles and schemes in three ways:

  - browsing an alphabetical, hierarchical list of schemes;
  - browsing an alphabetical, hierarchical list of subject terms drawn from the UNESCO Thesuarus;
  - searching.

The corresponding three pages can all be reached from links on the front page. The search page is can also be reached from the navigation bar at the top of each screen.

An alphabetical list of the metadata-related tools in the Catalog is also provided, but there is no corresponding search function. It is anticipated that most users will come to the tools via the metadata scheme records, or else can use their browser's ‘Find in page’ facility to search for tools by name on the index page, but feedback on this point is welcome.

### Browsing by scheme name

The browse list for metadata schemes is arranged so that application profiles are shown below the scheme(s) on which they are based in a lower-order list. This means that the schemes listed at the top level are independently defined (i.e. not derived or adapted from another scheme), and that profiles based on multiple schemes may appear in several places.

### Browsing by subject term

The first term in the list is ‘Multidisciplinary’, capturing those schemes without a particular disciplinary focus. The remaining top level terms correspond to the UNESCO Thesaurus ‘groups’; these are not filtered, so following some of these links may result in an empty list of schemes.

The second-level terms correspond with UNESCO Thesaurus sub-groups, and lower level terms with UNESCO Thesaurus concepts. These are filtered so terms with no associated schemes are not shown.

### Searching

It is possible to search on the following fields:

  - title or name of the metadata scheme;
  - subject keyword (i.e. group, sub-group or concept from the UNESCO Thesaurus);
  - identifier (internal or external);
  - funder;
  - data type (keyword or identifying URL).

In the screenshot, the latter two are hidden since at the time of writing data types and funding information had not been added to the Catalog database.

![Search form](https://raw.githubusercontent.com/wiki/rd-alliance/metadata-catalog-dev/search-form_crop.png)

All the above fields autocomplete with values present in the database. If more than one field is used, the search is broadened: the search criteria are joined with a Boolean 'OR'. Within a given field it is possible to use wildcard syntax, i.e. `*` for 0 or more missing characters, `?` for one missing character. It is not possible, however, to search for more than one value at once within a given field. Again, feedback is welcome on whether to support more advanced searches.

## Contributing to the Catalog

# Developer Guide the the Catalog

# Adoption

# Sustainability plan
