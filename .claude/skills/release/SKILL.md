---
name: release
description: Release a new version of flutter_phone_lib - bump the version, write the CHANGELOG entry, open the release MR, publish to pub.dev and tag it. Use when the user says "release", "make a release", "release 1.0.18" or "publish a new version".
argument-hint: "[patch|minor|major|<version>]"
disable-model-invocation: true
---

# Release flutter_phone_lib

Apps (vialer, conversations) get the package from pub.dev, so a release is only done once it is
published. The release is published straight from its branch: don't wait for the MR to merge.

## 1. Start from main

1. `git status --porcelain`. If there are uncommitted changes, stop and ask. Never `git stash`.
2. If the current branch isn't `main`, check `git log origin/main..HEAD`. If it has commits, ask
   whether to release `main` without them or to ship that branch first. Don't release a branch
   that isn't merged.
3. `git switch main && git pull --ff-only`.

## 2. Pick the version

- The current version is `version:` in `pubspec.yaml`.
- `$ARGUMENTS` may be `patch`, `minor`, `major` or an exact version. Without one, bump the patch.
- `git ls-remote --tags origin "v<version>"` and the CHANGELOG must not have it yet.

## 3. Find what changed

- The last release is the last commit that changed the version:
  `git log -1 --format=%H -G '^version:' -- pubspec.yaml`.
- Read `git log --no-merges <last>..HEAD` and the diffs of anything whose effect isn't clear
  from its subject.
- If there are no changes since the last release, stop and say so.

## 4. Write the release

Change exactly three things:

1. `pubspec.yaml`: `version: <new>`.
2. `example/pubspec.lock`: the `version:` line of the `flutter_phone_lib` path package. Edit it
   directly; don't run `pub get` for it.
3. `CHANGELOG.md`: a new section at the top, under `# Changelog`:

   ```
   ## [<new>] - <YYYY-MM-DD>

   - <change>
   ```

Write the entries for the developers of the apps, matching the existing ones:

- One bullet per change they would notice: behaviour, fixed bugs, API, requirements (Flutter,
  Dart, SDK, dependency versions). Leave out tests, CI, refactors and tooling.
- Full sentences in plain language. Say which platform, if only one: "On iOS, ..." or
  "Fixed a bug on Android where ...".
- Explain the visible effect and what was wrong before, not the code that changed.
- Say what an app has to change for anything breaking.

## 5. Check and review

1. `flutter analyze --no-pub` and `flutter test --no-pub`. Stop on failures.
2. `flutter pub publish --dry-run`. Stop on errors or warnings.
3. Show the user the new version and the CHANGELOG entry, and wait for their go-ahead. They
   will be published to pub.dev, where a version can't be taken back.

## 6. Ship

Once the user agrees, do all of this without stopping:

1. `git switch -c chore/release-<new>`
2. `git commit -am "chore: release <new>"`. One line, no body.
3. `git push -u origin chore/release-<new>`
4. Open the MR to `main` following the `create-merge-request` skill: title `Release <new>`,
   description the CHANGELOG bullets, shortened where needed.
5. `flutter pub publish --force`. If it asks to log in, have the user run `! dart pub login`,
   then run it again.
6. `git tag -a v<new> -m "Release <new>"` and `git push origin v<new>`.
7. `git status --porcelain` must be empty: no lockfile or generated changes left behind.

Finish with the MR link, the pub.dev link (`https://pub.dev/packages/flutter_phone_lib/versions/<new>`)
and the tag.
