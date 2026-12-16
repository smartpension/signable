# Changelog
All notable changes to this project will be documented in this file.

## [0.4.0] - 2026-12-16

### Added
  - `Signable::Envelope#download` / `Signable::Query::Client#download` wrap the `/download` endpoint
    (PDF, or ZIP for multi-document envelopes). Unlike the other calls it verifies TLS and has a 30s timeout.

### Changed
  - Updated the Ruby version used on CI.

## [0.3.1] - 2026-02-26

### Changed
  - Upgraded `httparty` runtime dependency from `~> 0.13` to `~> 0.24`.
  - Loosened development dependency constraints (`bundler`, `rspec`, `rubocop`, `rubocop-rspec`) and
    updated the rubocop-rspec config and specs to match (no runtime changes).

## [0.3.0] - 2024-10-22

Bumped dependencies versions (ruby >= 3.1, activesupport >= 7.0)

## [0.2.0] - 2022-03-07

### Added
  - Add the ability to create auto expiring documents.
  - Small refactoring to fix specs structure

## [0.1.0] - 2021-06-18

### Added
  - rubocop
  - fixed all the cop violations
  - github workflow for rubocop

## [0.0.7] - 2021-06-10

### Fixed
  - Implement missing `remind` method in `Envelope`

## [0.0.6] - 2021-05-27

### Added
  - Add a wrapper of the `/remind` endpoint for the "Envelopes" resource on the Signable API.
  - Setup a GitHub Action to run `bundle exec rspec` upon pushes to pull requests branches.
  - Improve test suite by adding VCR and recording initial cassettes.
  - Document new testing procedures in README.md
