#!/usr/bin/env nu
use lib/update.nu *

let f = $"($env.FILE_PWD)/package.nix"
let commit = (gh api repos/iOrange/bcdec/commits/master | from json)
let rev = $commit.sha
let old = (open --raw $f | parse --regex 'rev = "(?<r>[^"]+)";' | get r.0?)
if $old == $rev { exit 0 }

let date = ($commit.commit.committer.date | str substring 0..9)
let hash = (nurl -H https://github.com/iOrange/bcdec $rev | str trim)

update-file $f { version: $"0-unstable-($date)", rev: $rev, hash: $hash }
