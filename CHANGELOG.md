# Unreleased

# v0.5.1

fixed an erroneous reference to :root action (broke specs if 
config.action_controller.raise_on_missing_callback_actions = true in test)

# v0.5.0
This version supports:

* thredded v2.0+
* rails 8.0+ (dropped support for rails < 8.0)
* ruby 3.4+ (dropped support for ruby < 3.4)

Other changes:

* `jquery_ujs` / `rails-ujs` is no longer needed: thredded-workgroup's ajax requests now send the CSRF token themselves
  (jquery itself is still needed)

# v0.4.1

* Fix for a bug with pagination

# v0.4.0

This version supports:

* thredded v1.0 +
* rails 6.0 (with zeitwerk)

# v0.3.0, v0.3.1

This version supports:

* thredded v1.0 +
* rails 5.2

v0.3.1 was just a fix to a link in the gem

# v0.2.1

Support sprockets 4

This version supports:
 
 * thredded v0.16.0+
 * rails 4.2 - 5.2

# v0.2.0

It's the first actual release (the theoretical v0.1.0 was only on github and never released as a gem)

This version supports:
 
 * thredded v0.16.0+
 * rails 4.2 - 5.2
