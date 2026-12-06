#!/usr/bin/env -S just --justfile

PACKAGE_NAME := "dtrx"

default: build

sources:
  spectool -g {{ PACKAGE_NAME }}.spec

verify: sources
  # Verify sources before creating the SRPM; -bs skips %prep and -ba runs it later.
  rpmbuild -bp {{ PACKAGE_NAME }}.spec --define "_sourcedir $(pwd)"

srpm: verify
  rpmbuild -bs {{ PACKAGE_NAME }}.spec --define "_sourcedir $(pwd)"

build: verify
  rpmbuild -ba {{ PACKAGE_NAME }}.spec --define "_sourcedir $(pwd)"
