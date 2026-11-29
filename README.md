<!---
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements.  See the NOTICE file
distributed with this work for additional information
regarding copyright ownership.  The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License.  You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
-->

# Tooling ATR Maven Example

This is an example project issued by Tooling at the ASF. It contains no user facing functionality.
We do not make guarantees about any of its content, nor the continued existence of this project.

It is a proof of concept of [ATR upload from GitHub Actions](https://releases.apache.org/docs/github-actions-uploads)
for projects built with Maven.
The release runs in GitHub Actions with:
- the [usual Maven TLP release process](https://maven.apache.org/developers/release/maven-project-release-procedure.html)
- based on `mvn release:prepare release:perform`,
- as supported by [ASF Parent POM](https://maven.apache.org/pom/asf/),
- and [Publishing Maven Artifacts to Maven Central](https://infra.apache.org/publishing-maven-artifacts.html).

## Links

- [ATR upload from GitHub Actions](https://releases.apache.org/docs/github-actions-uploads)
- [`tooling-atr-maven-example` project on ATR](https://releases.apache.org/projects/tooling-atr-maven-example)
- [ATR Maven Plugin](https://apache.github.io/tooling-atr-maven-plugin/)
- [ASF parent POM](https://maven.apache.org/pom/asf/)
