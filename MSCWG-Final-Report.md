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

All the above fields autocomplete with values present in the database. If more than one field is used, the search is broadened: the search criteria are joined with a Boolean ‘OR’. Within a given field it is possible to use wildcard syntax, i.e. `*` for 0 or more missing characters, `?` for one missing character. It is not currently possible, however, to search for more than one value at once within a given field. Again, feedback is welcome on whether to support more advanced searches.

### Viewing

When searching or browsing by subject, the results come back as a series of panels showing the name and description of each matching scheme. Select the name to navigate to the record.

![Search results](https://raw.githubusercontent.com/wiki/rd-alliance/metadata-catalog-dev/search-results_crop.png)

The records themselves start with the name and description of scheme, followed by the other information collected about it.

  - You can search for other schemes tagged with the same subject term or
    data type by selecting the appropriate button.

  - Selecting buttons such as ‘View specification’ or ‘View website’ will take
    you off-site to the respective resource.

  - You can select to name of a maintaining organization, funding body or known (corporate) user of a scheme to search for other schemes maintained, funded or used by that organization, respectively.

  - In the section ‘Relationships to other metadata standards’, hyperlinked
    names of standards take you to the Catalog page for that standard.

  - Similarly, in the ‘Tools’ section, the hyperlinked names take you to the
    Catalog page for the respective tool.

![Catalog page for the DDI standard](https://raw.githubusercontent.com/wiki/rd-alliance/metadata-catalog-dev/scheme_crop.png)

## Contributing to the Catalog

### Signing in

To make contributions to the Catalog, you must first sign in using the link in the top navigation bar.

![Page for signing in to the Catalog](https://raw.githubusercontent.com/wiki/rd-alliance/metadata-catalog-dev/sign-in_crop.png)

The preferred way of signing in is to via the RDA website.

 1. Go to <https://rd-alliance.org/user> and sign in there.

 2. On successfully signing in, you will be redirected to your profile page. In the address bar of your browser, you should see a URL like this: `https://rd-alliance.org/users/jane-doe`. The portion after `users/` (`jane-doe` in this case) is your OpenID username. Copy the whole URL.

 3. On the Catalog ‘Sign in’ page, paste the URL into the ‘OpenID URL’ box and add `/openid` to the end, e.g. `https://rd-alliance.org/users/jane-doe/openid`.

 4. Select the ‘Sign in’ button.

The first time you do this, you will be redirected to the RDA website, where you will be asked if you want to use your credentials to log into the site. Once you have accepted, you be asked to set up your account for the Catalog. Your account details consist of your OpenID, and your name and email address. This is the minimum needed to be able to track your contributions in the database log. Since these details will be permanently attached to any edits you make, it is recommended that you do not use a personal email address.

On subsequent occasions you will be redirected to the front page after signing in. You will see an additional link in the top navigation bar, ‘My Profile’, which you can follow should you wish to update your name or email address.

### Adding new records

On signing in, you will see an additional section on the front page headed ‘Make changes’.

![Front page of the Catalog after signing in](https://raw.githubusercontent.com/wiki/rd-alliance/metadata-catalog-dev/front-page-user_crop.png)

From here you can add new records to the database. If you have several records to add, it is most efficient do so in the following order, due to the directionality of the relationships between records:

 1. organizations;
 2. metadata schemes;
 3. metadata-related tools, mappings and endorsements.

### Editing existing records

To modify an existing record for a metadata scheme or related tool, navigate to the page corresponding to the record. At the end of the page, follow the link that says ‘Edit this record’.

![Links added to a Catalog page to allow editing](https://raw.githubusercontent.com/wiki/rd-alliance/metadata-catalog-dev/scheme-user_crop.png)

To modify the record for an organization, mapping or endorsement, first find a Catalog page (for a scheme or tool) where the entity appears. At the end of the set of links associated with it, you will find an ‘Edit record’ link. The changes you make will (of course) be reflected everywhere that entity appears in the Catalog.

### Using the editing forms

The forms for editing records are largely self-explanatory. Fill in as many fields as you can following the inline instructions.

If you need to link to a metadata scheme or organization that is not already in the Catalog, use the ‘Add scheme’ or ‘Add organization’ button provided to open up a new editing window and add it. You will need to reload your first editing page to see the new record.

The records for metadata schemes and tools allow you to provide more specific information for particular versions. Alongside each known version you will see a link ‘Add version-specific details’. This will open up a new window which will be very like the first, but the versions section will be missing. You should only add information to this form that is unique to this particular version; this will prevent needless repetition on the parent page.

Some sets of fields can be repeated. You will see that one blank row is provided at a time. If you need to add several sets of information, save your changes after adding each one, and a new row will be added after each save. For this reason, the page does not automatically close or take you back to the finished Catalog page after saving, but instead allows you to continue editing.

Once you have saved all your changes, you can either close the window (if it was spawned during the editing process) or select ‘Cancel’ to return to the normal Catalog page.

As part of the maintenance phase for the Catalog, we have plans to make this process smoother using AJAX (Asynchronous JavaScript and XML).

# Developer Guide to the Catalog

# Adoption

# Sustainability plan
