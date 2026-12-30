# Contributing to ConvertIt

Thank you for helping. ConvertIt is private for now, so these steps are for invited collaborators.

## Before you start

- **Fixing a bug or adding a conversion?** Tell the maintainer first, so nobody else does the same work. If there's an issue for it, comment there.
- **Fixing a typo?** Go straight to a pull request.

## Make your change

1. Clone this repository. You don't need a fork.
2. Create a branch with a descriptive name, such as `add-inches-to-centimetres`. Don't commit directly to `main`.
3. Make one change. Send unrelated changes separately.
4. Run the app in the simulator and check the result with a value you know, such as 10 miles, which is 16.09 km.
5. Review your changed files. `project.pbxproj` should not be among them, unless your change needs it. Choosing a signing team changes that file, and you don't need a team to use the simulator.

## Add a conversion

In `ConvertIt/Conversion.swift`:

1. Add a `static let` beside the existing conversions.
2. Add it to the `all` list.

## Open a pull request

Say what you changed and why. If there's an issue for it, include `Closes #` with its number. The maintainer may ask for changes before merging. Push them to the same branch, and the pull request updates itself.
