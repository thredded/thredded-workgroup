The checklist for releasing a new version of Thredded.

Pre-requisites for the releaser:

* Push access to RubyGems.

Release checklist:

- [ ] Update gem version in `version.rb`.
- [ ] Update `CHANGELOG.md`.
- [ ] Wait for the GitHub Actions build to come back green.
- [ ] Tag the release and push it to rubygems:

  ```bash
  rake release
  ```
