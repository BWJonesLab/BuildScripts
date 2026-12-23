# BuildScripts

How each connectome volume was built with [Nornir](https://github.com/jamesra/nornir): the build commands in order, the
settings that differ from the defaults, and the reason for each.

## Current volumes

Each folder has a `README.md` with the commands and how to resume a stopped build. `<volume>` stands for the path to the
volume.

- [RC1_Crush](RC1_Crush/README.md)
- [RC2-v2](RC2-v2/README.md)
- [RC3-v2](RC3-v2/README.md)

## Earlier volumes

The other folders hold the Windows scripts used for earlier builds: `RC1`, `RC2`, `RC3`, `RPC1`, `RPC2`, `RPC3`, `Sig`, and
the shared `Core`, `Reorder` and `Merge.cmd`. They are kept as a record of the settings used. Some name servers and stage
arguments that have since changed.

## Keeping this current

- Commit when a build command, an argument or its reason changes, not after every run.
- This repository is public. It holds commands and reasons only. A volume's state, its problem sections and its decisions
  are in `VOLUME_STATE.md` in the volume's root folder.
- Leave out images, transforms, logs, server addresses, internal paths, credentials, and names or emails of people.
