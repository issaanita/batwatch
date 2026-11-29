# BATwatch

Keeping watch over the BAT 🦇🔋 from the Watchtower's console<br>
BATwatch is a research project on battery telemetry on Linux

## Table of contents

[1. What is this project about?](#1-what-is-this-project-about)<br>
[2. Outcomes](#2-outcomes)<br>
[3. Scope Note](#3-scope-note)<br>
[4. Start here](#4-start-here)<br>
[5. Repository layout](#5-repository-layout)<br>
[6. Credits](#6-credits)<br>

## 1. What is this project about?

How is battery information exposed on different hardware? Rather, what is exposed at all?

If little information is exposed, what can be inferred to estimate battery health and cycle count on mute firmware?

What even is "_mute firmware_"?

> #### <u>mute firmware:</u>
>
> A term used in this project to describe firmware that exposes limited battery telemetry or provides incomplete battery information

My goal is to answer these questions through this project

## 2. Outcomes

- Reduce time and effort spent on digging up battery information

- Understand why battery information is difficult to obtain on certain hardware and investigate alternatives

- Consolidate every new skill learned in this project into developing a tool prototype that outputs needed battery data instead of running multiple commands and performing calculations manually

## 3. Scope Note

BATwatch is intended as a research and learning project<br>
The resulting software is an outcome of this project not its sole objective

A Windows version is planned as future work. Linux comes first

## 4. Start here

1. Find out [what this project is about](#1-what-is-this-project-about) and its [outcomes](#2-outcomes)
2. Check the [requirements](REQUIREMENTS.md)
3. Go through the [skills](src/bash-skills/) in order starting with [the first skill](src/bash-skills/1-sys/)
4. Run a skill from the repository root:

```bash
bash src/bash-skills/1-sys/calculations.sh
```

### Before you begin

- Skills are numbered and build on each other
- Skills only read battery files and print results
- Some skills deliberately start with a naive solution. The next skill exposes its limitations and improves on it. This is by design, not an oversight

#### Battery name

Skills assume the battery is named `BAT0`<br>
If yours has a different name, update the path in the script. To list the batteries on your system:

```bash
ls /sys/class/power_supply/
```

## 5. Repository layout

```
src/bash-skills/   learning notes
CHANGELOG.md       release history
REQUIREMENTS.md    what the project needs
LICENSE            MIT license
```

## 6. Credits

External work, algorithms, research, tools and other relevant material or code used throughout the research process will be credited according to their respective licenses
