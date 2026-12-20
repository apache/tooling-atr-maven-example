#!/usr/bin/env bash
# Licensed to the Apache Software Foundation (ASF) under one
# or more contributor license agreements.  See the NOTICE file
# distributed with this work for additional information
# regarding copyright ownership.  The ASF licenses this file
# to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance
# with the License.  You may obtain a copy of the License at
#
#       http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.

# Verifies that the commit built by `release:perform` is the one `release:prepare` created and pushed.
#
# Usage: verify-release-commit.sh <tag> <checkout-dir> <default-branch> <workflow-run-url>
#
# Run from the working copy `release:prepare` ran in. Fails unless:
#   1. HEAD of <checkout-dir> is the commit of the LOCAL tag <tag>,
#   2. that commit carries a `Workflow-run: <workflow-run-url>` trailer, i.e. this workflow run created it,
#   3. that commit is on the first-parent history of the remote <default-branch>,
#      i.e. the default branch had it as its tip.
# On success, prints the verified commit SHA on stdout.

set -euo pipefail

if [[ $# -ne 4 ]]; then
  echo "Usage: $0 <tag> <checkout-dir> <default-branch> <workflow-run-url>" >&2
  exit 2
fi

tag=$1
checkout_dir=$2
default_branch=$3
workflow_run_url=$4

fail() {
  echo "::error title=Release commit verification failed::$*" >&2
  exit 1
}

tag_sha=$(git rev-parse --verify --quiet "refs/tags/${tag}^{commit}") \
  || fail "Local tag '${tag}' does not exist."

checkout_sha=$(git -C "$checkout_dir" rev-parse --verify --quiet 'HEAD^{commit}') \
  || fail "'${checkout_dir}' is not a Git working copy."

[[ $checkout_sha == "$tag_sha" ]] \
  || fail "'${checkout_dir}' is at ${checkout_sha}, but local tag '${tag}' points to ${tag_sha}."

commit_run_url=$(git log -1 --format='%(trailers:key=Workflow-run,valueonly)' "$tag_sha")
[[ $commit_run_url == "$workflow_run_url" ]] \
  || fail "Commit ${tag_sha} was not created by this workflow run: its Workflow-run trailer is '${commit_run_url}', expected '${workflow_run_url}'."

git fetch --quiet --no-tags origin "+refs/heads/${default_branch}:refs/remotes/origin/${default_branch}" \
  || fail "Cannot fetch branch '${default_branch}' from origin."

# Process substitution instead of a pipe: with `pipefail`, `grep -q` exiting early would make `git rev-list` die of
# SIGPIPE and the pipeline fail even when the commit is found.
grep -qxF "$tag_sha" <(git rev-list --first-parent "refs/remotes/origin/${default_branch}") \
  || fail "Commit ${tag_sha} is not on the first-parent history of origin/${default_branch}."

echo "$tag_sha"
