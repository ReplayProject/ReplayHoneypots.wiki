## Summary
The purpose of this CLI is to allow management of honeypots in ways that would be unintuitive through a GUI. The CLI will be primarily dealing with requirement `3.4` and `3.1`. Here is a non-inclusive list of features and the requirements that are also associated with each aspect of the system:

- SSH Key management - N/A
- Environment Config/Setup - 2.1, 2.2
- Port Payload Config - 1.1, 1.2.3
- Whitelist Config - 1.2.4

 More Details will come to this document as progress is made on CLI implementation.

## Usage
The CLI may be used in two ways: **programmatically** or **interactively**.

Here is an example of using the CLI as a scripting tool: *(subject to change)*
```
Usage: replay_cli.py [OPTIONS] COMMAND [ARGS]...

  Straightforward CLI for managing & deploying honeypots

Options:
  --help  Show this message and exit.

Commands:
  addhost            Add a host
  checkstatus        Check the status of hosts
  configurehoneypot  Configure a honeypot through a live...
  reinstallhoneypot  Reinstall and restart a honeypot
  removehost         Remove a host
  start              Run this CLI in interactive mode
  starthoneypot      Start a honeypot
  stophoneypot       Stop a honeypot
  uninstallhoneypot  Stop and uninstall a honeypot
  ```

This is what the CLI looks like when running interactively.
![Replay CLI](./images/replay-cli.png)

### Add Host
### Check Status
### Configure Honeypot
### Reinstall Honeypot
### Remove Host
### Start
### Start Honeypot
### Stop Honeypot
### Uninstall Honeypot

## In Progress
- Integration with docker
- Health Metrics
- Editing/Managing Config Files
- SSH KEY Generation/Setup
...
