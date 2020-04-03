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
Add a host's data to the CLI. 

The following fields are required for every new host: 
- Hostname (must be unique) 
- User 
- IP Address (must be valid and unique)
- SSH Key (must be a valid and accessible file)

Additionally, the following fields are generated for every new host: 
- status = inactive
- installed = False

### Check Status
Check a host's status by making sure that we can ssh into the host. 

The following fields are used: 
- User
- IP Address 
- SSH Key

### Configure Honeypot
Adjust a deployed honeypot's configuration through a live ConfigTunnel connection. 

The following fields are used: 
- IP Address

Additionally, the user is prompted for the following: 
- Configuration command 

### Reinstall Honeypot
Reinstall and rerun an installed honeypot. 

The following must be true: 
- installed = True

The following fields are used: 
- User
- IP Address
- SSH Key

Additionally, the user is prompted for the following: 
- Zip file of the repo (must be a valid and accessible file)
- Password

Lastly, the following fields are modified: 
- status = active
- installed = True

### Remove Host
Remove a host's data from the CLI. 

The following must be true: 
- installed = False

### Start Honeypot
Install a honeypot (if it does not reside on the host yet) and start the honeypot. 

The following must be true: 
- status = inactive

The following fields are used: 
- User
- IP Address
- SSH Key

Additionally, the user is prompted for the following: 
- Zip file of the repo (must be a valid and accessible file)
- Password

Lastly, the following fields are modified: 
- status = active
- installed = True

### Stop Honeypot
Stop a honeypot. 

The following must be true: 
- status = active

The following fields are used: 
- User
- IP Address
- SSH Key

Additionally, the user is prompted for the following: 
- Password

Lastly, the following fields are modified: 
- status = inactive

### Uninstall Honeypot
Stop (if it is running) and uninstall a honeypot.

The following must be true: 
- installed = True

The following fields are used: 
- User
- IP Address
- SSH Key

Additionally, the user is prompted for the following: 
- Password

Lastly, the following fields are modified: 
- status = inactive
- installed = False

## In Progress
- Integration with docker
- Health Metrics
- Editing/Managing Config Files
- SSH KEY Generation/Setup
...
