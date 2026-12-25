# Changelog


## [6.1.7-4](https://github.com/eea/eionet-backend/releases/tag/6.1.7-4) - 2026-12-25T01:03:48Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-5 ~ 6.1.7-6 

##### eeacms/plone-backend:[6.1.7-6](https://github.com/eea/plone-backend/releases/tag/6.1.7-6)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.7 ~ 1.8


## [6.1.7-3](https://github.com/eea/eionet-backend/releases/tag/6.1.7-3) - 2026-12-23T19:16:01Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-4 ~ 6.1.7-5 

##### eeacms/plone-backend:[6.1.7-5](https://github.com/eea/plone-backend/releases/tag/6.1.7-5)
###### Dependency updates

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel/releases): 1.4 ~ 1.5

* Fix: Replace ``pkg_resources`` with ``importlib.metadata`` in ``@system``
 endpoint for Python 3.13 / setuptools compatibility.
 [avoinea]
* Change: Bump ``betterleaks-action`` to ``v0.3.0``.
 [avoinea]

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.5 ~ 9.0

* Breaking: Remove legacy captcha browser views and REST API endpoints and add
 upgrade step to clean up legacy captcha registry records.
 [jladage, avoinea]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 14.3 ~ 14.4

* Bug fix: working copies of folderish content get a complete "Initial
 version". Reverting a working copy to it no longer empties it and no longer
 makes Apply fail with "Unauthorized" - refs #311249
 [dobri1408]


## [6.1.7-2](https://github.com/eea/eionet-backend/releases/tag/6.1.7-2) - 2026-12-23T01:35:01Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-3 ~ 6.1.7-4 

##### eeacms/plone-backend:[6.1.7-4](https://github.com/eea/plone-backend/releases/tag/6.1.7-4)
###### Internal

- ci(betterleaks): use the shared EEA action and add a weekly history audit - [valentinab25 - [`a936721`](https://github.com/eea/plone-backend/commit/a9367219cf93758c8e87a1cc483427b1724c104f)]

### Internal

- ci(betterleaks): use the shared EEA action and add a weekly history audit - [valentinab25 -  [`fc389ad`](https://github.com/eea/eionet-backend/commit/fc389ad6fcc3c5856f27a540576aeaf6dcb5a0dc)]
## 6.1.7-1 (2026-12-22)

- Plone 6.1.7 (Plone security advisory 20261215)
- Create LDAP_DISK_STORAGE at container start (eea.ldapadmin fails to start
  without it when the countries download fails)
- amd64 and arm64 images

## 6.1.6-1 (2026-11-11)

- Plone 6.1.6 (Plone security advisory 20261110)

## 6.1.4-5 (2026-11-09)

- Fix setup_tools.py failing without an admin user in the Zope root

## 6.1.4-4 (2026-11-09)

- eea.userseditor 3.2
- Fix the LDAP dump failing on ldaps (CA bundle for python-ldap)

## 6.1.4-3 (2026-11-06)

- eea.ldapadmin 5.2, eea.userseditor 3.1
- account tools directly in /eionet-account-tools, user details page at
  /user, /users/<uid> redirect, no /directory, /ldap-roles and
  /ldap-organisations

## 6.1.4-2 (2026-11-06)

- eea.ldapadmin 5.1: Plone 6 Classic UI templates (plain jQuery instead of
  RequireJS, jQuery 3 fixes, Plone 6 layout, Operations in the right column)
- LDAP control panel: add/remove/move buttons of the attribute maps. The
  `yafowil.widget.dict` and `yafowil.widget.array` wheels install with
  underscore `.dist-info` names, so `yafowil.plone` left their JS/CSS out of
  its bundle; the image renames them to the dotted names, and embeds their
  icons in the widget CSS (relative image URLs do not resolve in the bundle)

## 6.1.4-1 (2026-10-29)

- Initial scaffold: Plone 6.1 Classic image based on `eeacms/plone-backend:6.1.4-23`
  with `eea.ldapadmin`, `eea.usersdb`, `eea.userseditor`, `naaya.ldapdump`
- Site setup script creating the account tools at the old portal paths,
  including `/ldap-roles` and `/ldap-organisations`
- naaya.ldapdump 2.0.1 from eggshop.eaudeweb.ro (Python 3 / Zope 5 port); drop yaml workaround
- naaya.ldapdump 2.0.3 (closes the SQLite connection after dumps and reads)
- eea.ldapadmin 5.0 and eea.userseditor 3.0 (Plone 6 / Zope 5+ releases); drop the
  dnspython workaround (eea.ldapadmin 5.0 no longer depends on sparql-client)
- `scripts/dump_ldap.py` for the LDAP cache cron job
- Image tests (EEA harness plus `eionet-tools`), Jenkinsfile, release docs
- Local development stack: test LDAP with Eionet schema, mailtrap
