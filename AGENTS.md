# AGENTS.md -- homebrew-tap

The Homebrew tap: three formulae, `magmacrunch`, `magmascript` and
`texastoast`, each tracking its PyPI sdist. 15 tracked files.

## This repository is PUBLIC

It is one of four in the organisation that are, as of 2027-01-01 (`.github`,
`magma-themes` and `site` are the others), and it stays public because a
private tap breaks `brew install` for everybody. Consequences that bite:

- **Nothing secret goes in here**, and nothing derived from a secret.
- **Its CI must not name a self-hosted runner.** The organisation's Default
  runner group sets `allows_public_repositories = false`, so a public repo
  pointed at an org runner **queues for ever rather than failing**. Every job
  here runs on `ubuntu-latest`, deliberately, and a public repo's standard
  runner minutes are free and unlimited, so there is nothing to save.
- `wiki/` is tracked here **and** published, so those three pages are install
  documentation and nothing else.

## Public is no longer enough for `brew install` to just work

Homebrew 7.0.9 refuses to load a formula from an untrusted third-party tap,
whatever the repository's visibility. `brew trust --tap magmacrunch-media/tap`
clears it, recorded per user and per machine, so a new machine needs it again.

**The trap is the upgrade, not the install.** Measured on 7.0.9 with nothing
trusted:

| command | result |
|---|---|
| `brew install magmacrunch-media/tap/magmascript` | installs, and trusts **that one formula** |
| `brew tap ...` then `brew install magmascript` | refused |
| `brew upgrade magmascript` | refused |

Naming the tap in full is itself the signal of intent, so a first install
succeeds and the refusal arrives weeks later, naming the tap rather than the
Homebrew change that introduced the rule. `README.md` carries that table; keep
it accurate, and do not tell people to trust before an install that does not
need it, which an early draft of that README did.

**Do not write a version boundary into any of this.** 7.0.9 has the gate, and
7.0.6 was never observed installing from this tap, only reporting an
already-installed version. "If `brew trust` is an unknown command your Homebrew
predates the gate" is the safe form and is what the README says.

## A leftover `bump/` branch is dangerous to merge

`bump.yml` opens a pull request per version set. `brew pr-pull` lands the
**bottled** formula on `main` and closes the pull request **without deleting
its branch**, and that branch still holds the **unbottled** formula.

So merging a stray `bump/` branch afterwards is a diff whose entire content is
the deletion of a working bottle block, which sends every user on every
platform down a source build. Seven accumulated that way, and one had decayed
to exactly that: eight lines, all of them a bottle block going away.

`publish.yml` deletes the branch now, gated on the push having succeeded,
because until that push lands the branch is the only copy of the
bottle-bearing commit. There are none today. **Delete a stray one; never merge
it.**

## `GITHUB_TOKEN` cannot open a pull request here

`can_approve_pull_request_reviews` is false at **both** the organisation and
the repository level, and it is read at both, so Actions may not create one at
all:

```
GitHub Actions is not permitted to create or approve pull requests
```

`bump.yml` mints an installation token from the `magmacrunch-release` GitHub
App instead. That App is usually described as the cross-repo answer; this is
the other case, a repo that cannot act on itself.

**Flipping the flag is the smaller fix and the wrong one.** A pull request
opened with `GITHUB_TOKEN` starts no workflow runs, so `tests.yml` never fires,
no bottles are built, and `pr-pull` has nothing to attach: an inert pull
request needing a manual close-and-reopen every morning. The App's pull
request does trigger CI, which is demonstrated rather than reasoned: PR #9 was
authored by `app/magmacrunch-release` and `brew test-bot` ran across four
platforms on it.

That mattered for a long time. `bump.yml` had **38 runs and every one of them
red** before 2026-10-05, regenerating the formulae correctly each night and
dying at `gh pr create`, while the formulae sat releases behind PyPI. A daily
red cron nobody reads is worse than a check that passes by finding nothing.
Count them rather than trusting this paragraph:

```sh
gh run list -R magmacrunch-media/homebrew-tap --workflow bump.yml --limit 100 \
  --json conclusion --jq 'group_by(.conclusion)[]|"\(.[0].conclusion) \(length)"'
```

## The branch push has to be the App's too

`bump.yml` **rebuilds a waiting bump branch whenever a dependency releases**,
because it regenerates the resource blocks every run and pushes when the tree
differs. That is correct. Until 2026-11-19 the push itself was not the App's:
`setup-homebrew` puts `GITHUB_TOKEN` in a global
`http.https://github.com/.extraheader`, the App token went only to `gh`, so the
push was made as `github-actions[bot]`. GitHub holds the `pull_request` runs
such a push triggers at **`action_required`**, so the new head had no bottles
and `pr-pull` had nothing to attach to it.

That held magmacrunch 0.19.4 (#19) from 2026-11-12 to 2026-11-19. Bottles were
built on 11-10 for `7fcf37f`; `markdown-it-py` 4.3.0 and `mdit-py-plugins`
0.7.0 reached PyPI about 90 minutes later, and the 11-12 run pushed `cf44344`.
`gh pr checks` read "no checks reported", which looks like CI never ran. The
runs exist, under `gh run list --branch bump/<name>`, at `action_required`.
**`gh run rerun <id>` by a person releases them**; then dispatch `publish.yml`
with `head_sha` set to the new head.

Fixed in `0808188`: the push clears the inherited extraheader with an empty
value and sets the App's, for that one command. **The empty value is load
bearing.** Without it git sends both headers and GitHub answers 400, the fault
that broke magmascript's `update-tap` from v3.2.2 to v3.2.4. Checked with
`GIT_TRACE_CURL=1 GIT_TRACE_REDACT=0` against a throwaway global config: one
`Authorization` header with the reset, two without.

**Not yet exercised in CI.** The next dependency release on a waiting bump is
the test: its runs should show `magmacrunch-release[bot]` and start on their
own.

## The workflows

| | |
|---|---|
| `bump.yml` | points each formula at the newest sdist, regenerates resources, opens a pull request. **Nothing watches PyPI for it**: dependabot here covers `github-actions` only, so the formulae move when this runs or when somebody remembers |
| `tests.yml` | `brew test-bot` on push to `main` and on pull requests, `fail-fast: false` across the platform matrix, because a cancelled leg uploads no bottle and a formula landing without one is the source-build problem above |
| `publish.yml` | `brew pr-pull` by `workflow_dispatch` with a pull request number. **This is the route, not a laptop:** the Mac here has Homebrew but no `gh` and no `HOMEBREW_GITHUB_API_TOKEN`, and `pr-pull` needs a token to fetch bottle artifacts and push |
| `conventions.yml` | the house checks. Em dash density is counted and warned about rather than gated, which is what lets the generated formulae need no exclusion |

## Check a version claim rather than repeating one

All three formulae matched PyPI as of 2026-10-09. That will go stale, and the
failure mode is quiet: `brew install` succeeds and hands over the wrong
version. Compare the `.tar.gz` version in each `Formula/*.rb` against
`pypi.org/pypi/<name>/json`.

<!-- shared-rules:start  Synced from magmacrunch-media/.github/agents-preamble.md. Do not edit here. -->
## House rules (shared)

Identical in every magmacrunch repo. The source is `agents-preamble.md` in the
public `.github` repo, and `agents-sync.py` in dev-tree replaces whatever sits
between these markers, so **an edit made here is reverted rather than spread.**
Change the source and re-sync. The source is public so that a drift check can
read it from any repo, including the three that are public themselves.

The sections ABOVE this block are the repo's own, and they win. Where a repo
states a different rule with a reason, that reason is the one to follow. This
block is last on purpose: a reader meets what is specific to the repo before
what is true everywhere.

### Commits

- **Commit as yourself. Any member of the `magmacrunch-media` org is correct**,
  loosened from the owner account alone on 2026-10-16. On the shared dev box
  that is `magmacrunchmedia <magmacrunchmedia@gmail.com>`, set by a `gitdir`
  conditional include, so do NOT set `user.email` in a repo there; a local value
  silently defeats it. `dev\jamccoy\` commits as Jake McCoy, by the same rule.
  `dev-tree/identity-sweep.sh` checks this by asking GitHub which account a
  commit belongs to and whether it is in the org, so there is no list of names
  to keep current and nothing to add when somebody joins.
- **No AI attribution anywhere**: not in commit messages, PR bodies, release
  notes, comments or docs. No `Co-authored-by` for a model, no generated-with
  line, no robot emoji.
- Subject lines are sentence-case and imperative, with no `feat:` or `chore:`
  prefix.
- Say what you verified and how. A commit that claims a result names the command
  or the file that produced it.

### Text

- **Write LF.** `core.autocrlf` is true on the dev box and does not normalise
  these repos on the way in, so a CRLF file stages as a whole-file rewrite that
  buries the real edit. The check is `git diff --numstat` against
  `git diff --numstat --ignore-cr-at-eol`: if they disagree, the CR is the diff.
- **Go easy on em dashes.** The objection is to them used heavily in prose, not
  to the character. CI counts them on added lines and warns; it does not block.
- Never convert the line endings of a third-party export or fixture. Those are
  pinned with `.gitattributes` on purpose.

### If this repo is checked out under `C:\magma\dev`

Several agent sessions share that one working tree and one index, so files you
never touched will already be staged, and they are somebody else's work in
flight. **Commit by pathspec**: `git commit -F <msgfile> -- <paths>`. Never
`git add -A`, `git commit -a`, `git reset --hard` or `git checkout -- .`.

A repo cloned outside that tree has one writer and none of this applies.

### Claims

**Cite the file or the command, not your reasoning.** Every wrong statement this
convention exists to prevent came from one of three things, each of which has
cost real time here:

- asserting from the shape of the code instead of reading it,
- reading a number correctly and reporting it without its denominator,
- reading back a write and believing the answer. An API can report success and
  show you nothing, or resolve an object that is attached to nothing.

So: measure, name the source, date anything that will go stale, and say plainly
what you did not check. A check that passes by finding nothing is the failure
this whole tree is organised against, which is why every checker here prints how
much it examined and fails when that comes back impossible.

### Code a person can read

Write for someone who knows the subject and has not seen this code. They should
be able to find where something happens and change it without reading it all.

- **Keep files short enough to read with some study.** A few hundred lines is
  the usual shape, and well over a thousand wants a reason. Generated files,
  vendored code and fixtures are exempt.
- **Each file says at the top what it does**, what state it reads and writes,
  and what calls it. Keep it to a few lines. Shared vocabulary goes in one
  place that the others point to.
- **Comments say why, in the present tense.** Do not restate the line below.
  The story of a past bug belongs in git; keep only the rule that stops it
  coming back.
- **Long functions get section markers** before anyone restructures them.
- **Names follow the subject.** Keep the symbols of the physics or the game.
  Explain short names in a glossary before renaming them.
- **Check every comment against the code.** A wrong comment is worse than none.
  If you cannot tell why something is so, say that in the pull request rather
  than guessing. A bug found while commenting gets reported, not fixed there.
- **One kind of change per pull request:** moves, comments, renames and
  behaviour apart. Prove the first three changed nothing: rebuilt output
  identical for a move, code identical with comments stripped for a comment
  pass.

Apply this to the code you are already working in. Do not sweep a repository
unless a person asks, and do not add a checker or a comment quota: whether it
reads well is a person's judgement.

### Design and intent

LLM tools are used here to free attention for design, not to skip it. The full
statement is `llm-tools.md` in the `company` repo.

- **Fun is the deliverable.** Whether something plays well, looks good and
  feels natural is the point, and that is a person's judgement. Bring
  decisions about feel, pacing, look and difficulty back to a person rather
  than settling them with a default.
- **Not a shortcut.** A smaller thing that has been tuned beats a complete one
  nobody has played. Do not trade care for speed.
- **Make our own software.** Prefer building the engine, editor or helper over
  pulling in a dependency when it shapes the work. Generated characters, art
  and levels are placeholders: the aim is our own editors, so a person can
  make and tweak them by hand.
- **No house AI style.** Avoid the stock patterns of generated work: centred
  hero, card grid, gradient buttons and emoji headings in layout; "not just X",
  buzzwords, filler and tidy triplets in writing. `tells-status.py` flags some
  of the writing ones. Match the project's own look and the author's voice.
- **Learn the languages we lean on.** C, JavaScript/TypeScript and Python are
  worth understanding, not only generating. When asked about non-obvious code,
  explain it rather than just swapping it out.
<!-- shared-rules:end -->
