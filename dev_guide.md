Table of Contents

- [Getting Started](#getting-started)
- [Testing](#testing)
  - [Honeypots](#honeypots)
  - [Management Frontend](#management-frontend)
  - [Command Line Interface](#command-line-interface)
- [Repo Structure](#repo-structure)
- [Source files of interest](#source-files-of-interest)
  - [PortThreadManager](#portthreadmanager)
  - [Sniffer](#sniffer)
  - [LogEntry](#logentry)
  - [PortListener](#portlistener)
- [APIs](#apis)
- [Troubleshooting](#troubleshooting)

## Getting Started

To begin development, there are two paths you can follow:

1. Develop taking advantage of the features docker yields

2. Develop by installing dependencies and code directly on your machine

We recommend that developers take advantage of docker, as it is easier once you get used
to the
[<span class="underline">docker cli</span>](https://docs.docker.com/engine/reference/commandline/cli/).
Docker also has a wonderful
[<span class="underline">VSCode extension</span>](https://marketplace.visualstudio.com/items?itemName=ms-azuretools.vscode-docker).
For this guide, we will not be using docker swarm mode, but rather the
[<span class="underline">docker-compose functionality</span>](https://docs.docker.com/compose/).
Keep in mind you will need at least version **1.25.4**.

Before starting this process, decide if you want to “bundle” the docker images with
snapshots of code or if you want the containers to react to code changes. From there,
edit **docker-compose.override.yml** (volumes and bind-mount options) accordingly,
looking for lines that say _“toggle for dev...”._ Additionally, you will need to update
the config files and the frontend **package.json** file to reflect the fact that you are
running on **localhost** or **127.0.0.1**. Optionally, you can also change the sniffer
mode in **PorthThreadManager.py** if you are recording too many logs.

1. Make sure you have docker-compose installed

```sh
$ docker-compose version
```

1. Pull the github repo onto your development machine

```sh
$ git clone https://github.ncsu.edu/engr-csc-sdc/2020SpringTeam18.git

$ cd 2020SpringTeam18
```

3. With the repo, build the frontend so the docker container does not need to handle the
   source files. Ensure
   [<span class="underline">NodeJS and NPM are installed</span>](https://nodejs.org/en/)
   and the system has been tested with node **v13.12.0**.

   1. Before build, update the public IP address (or localhost) in **package.json** to
      that of your machine.

```sh
$ cd management/frontend/
$ rm -rf .cache/ dist/ # optional cleanup from old builds
$ npm i --no-package-lock # (roughly 1:30 min)
$ npm run build # (roughly 1 min)<
$ cd ../..
```

4. Build the replay-manager and replay-honeypot docker images for local use

```sh
$ docker-compose build --parallel
```

1.  Launch the containers

```sh
$ docker-compose up
```

At this point, you should be able to see output from both containers in your terminal
and interact with the services on your own machine. You can run step 4 with the `“-d"`
flag to send the containers to the background.

1. To stop the containers, press `Ctrl+C` one time, and when that process is done, you
   may use the following command to remove the networks, configs, and containers made in
   step 4. Keep in mind that some caches for the frontend may still exist.

```sh
$ docker-compose down
```

## Testing

To run these tests while not in a docker container, you will need to install the
requirements file for the components you are testing. Also, every testing guide assumes
you start off in the root of the repo. Here is an example of what that looks like for a
python module:

```sh
$ pip3 install -r ./requirements.txt
```

### Honeypots

To run the tests on the honeypot’s codebase, an instance of couchdb must be running. See
the `stack_deploy.sh` script for instructions in the install guide. After that, follow
these steps:

1.  Move to the **“honeypots/honeypot”** folder.

```sh
$ cd honeypots/honeypot/
```

1.  Install requirements

2.  Clear out any old tests

```sh
$ sudo python3 -m coverage erase
```

1.  Run module tests

```sh
$ sudo python3 -m coverage run tests.py
```

1.  Run PortThreadManager.py tests

```sh
$ sudo python3 -m coverage run PTMTests.py
```

1.  To generate a report of the coverage, you can run:

```sh
$ sudo python3 -m coverage report --omit=/usr/**/*,/home/$USER/.local/**/*
```

The coverage output as of 5-01-2020:

```
Name                  Stmts  Miss Cover
------------------------------------------
Alert.py              12     6    50%
ConfigTunnel.py       174    19   89%
CronInstaller.py      65     6    91%
CronUninstaller.py    41     10   76%
Databaser.py          52     26   50%
LogEntry.py           17     1    94%
NmapParser.py         31     9    71%
Port.py               11     0    100%
PortListener.py       28     21   25%
PortThreadManager.py  115    90   22%
Sniffer.py            109    22   80%
tests.py              239    21   91%
------------------------------------------
TOTAL                 894    231  74%
```

### Management Frontend

To test the management frontend, ensure you have
[<span class="underline">nodejs & npm</span>](https://nodejs.org/en/) installed.

1. Move to the **“management/frontend/”** folder

```sh
$ cd management/frontend/
```

1. Install dependencies

```sh
$ npm i --no-package-lock
```

3. Run tests through npm script

```sh
$ npm test
```

4. **_Optionally,_** you can run individual files

```sh
$ npx ava test/specs/index.spec.js
```

5. To generate a report

```sh
$ npx nyc report
```

Coverage as of 5-01-2020 (abbreviated ):

| All files            | 65.86 | 54.74 | 48.31 | 66.07 |
| -------------------- | ----- | ----- | ----- | ----- |
| components           | 37.84 | 57.89 | 0     | 38.89 |
| doughnut.vue         | 75    | 100   | 0     | 75    |
| lineChart.vue        | 75    | 100   | 0     | 75    |
| metric-list-item.vue | 57.14 | 47.37 | 0     | 57.14 |
| sparkline.vue        | 19.05 | 42.86 | 0     | 20    |
| title.vue            | 60    | 88.24 | 0     | 60    |
| pages                | 75.46 | 53.38 | 59.72 | 75.48 |
| about.vue            | 73.77 | 48.28 | 58.33 | 74.58 |
| details.vue          | 62.16 | 56.41 | 40    | 60.56 |
| index.vue            | 94.12 | 56.52 | 85.71 | 93.75 |
| login.vue            | 78.79 | 48    | 66.67 | 81.25 |
| overview.vue         | 100   | 58.82 | 100   | 100   |

### Command Line Interface

To run the CLI tests, follow these steps:

1. Move to the test container folder

```sh
$ cd management/cli/test
```

1. Start the test container

```sh
$ docker-compose -f blank_machine.yml up -d
$ sudo ./ssh_firsttime.sh
Are you sure you want to continue connecting (yes/no)? yes
[sudo] password for fakehoney: winniewazhere
openssh-server:~$ exit
```

1. Move to the CLI folder

```sh
$ cd management/cli/
```

1. Install requirements

```sh
$ pip3 install -r requirements.txt
```

5. Clear out old test

```sh
$ sudo python3 -m coverage erase
```

6. Run module tests (takes 4ish minutes)

```sh
$ sudo python3 -m coverage run tests.py
```

7. Move to the test container folder

```sh
$ cd management/cli/test
```

8. Tear down the test container

```sh
$ docker-compose -f blank\_machine.yml down
```

## Repo Structure

At the top level, our repository has several bash scripts used to manage honeypots. Our
folder structure is as follows.

**Config** — This contains data that is used to customize each honeypot. Our honeypots
will look for a **honeypot.cfg** file in here by default to get basic configuration
information. A **honeypot_base.cfg** file is included in each repository with a default
layout of what information is needed in a configuration file. This .**cfg** file also
points to a json (by default, ours is called **senddata.json**) file, which contains a
list of ports and response information for each port. Our honeypots are made to reply to
pokes on certain ports; this file specifies what ports and what response to use.
**frontend_auth.json** contains login information for the frontend side of our
application.

**Logs** — Output folder for various logs.

**Management** — This contains code for both our administrative command line interface
(CLI) and the frontend. The CLI subfolder has several python files, pertaining to the
different operations our CLI can perform, including managing honeypots and installation.
The frontend subfolder is what runs our web interface and the UI’s authentication
server. This is primarily for allowing users to view logs and statistics about the
honeypots deployed within the system.

**Honeypots** — This is where the majority of our honeypot code lies. The testing_config
subfolder is similar to the high-level config folder, in that it contains configuration
files used for tests. There are also some optional configuration files pertaining to
docker. The honeypot subfolder (rename recommended so the structure doesn’t go
honeypots/honeypot) is where the honeypot code is.

## Source files of interest

### PortThreadManager

The main file for running our honeypots

- Collects configuration information, runs our Sniffer class, PortListeners, and waits
  for potential updates from the management server about configuration.
- The **getConfigData()** method is where configuration information is read from and is
  fairly concise.
- The **activate()** method runs the honeypot and could use a moderate refactor.
  - Code for running Sniffer and PortListener classes could be abstracted to another
    method to be better tested.
  - **activate()** returns a status number 0-3 depending on if anything was updated.
    This is based on hashed values of Sniffer and PortListener classes; if any changes
    actually occur, these values will change.
- An update-configuration alert is sent on startup. This alert could be removed in
  future iterations as it is redundant.
- Currently supports logging **TCP/UDP/ICMP** packets and responding to TCP.
  - Recommend adding support for responding to more traffic types. Can easily implement
    UDP handlers by adapting PortListener (_add another init parameter for UDP vs TCP,
    modify run() method, see
    [<span class="underline">here</span>](https://stackoverflow.com/questions/27893804/udp-client-server-socket-in-python)
    for reference_). Restructuring the **activate()** method would help.

### Sniffer

This acts as a [<span class="underline">Wireshark</span>](https://www.wireshark.org/) of
sorts in our honeypots. Any packet that goes into our honeypot is analyzed and sent to
the database through Sniffer. The centerpiece of the program is the scapy library’s
**sniff()** function. Pass this a filter and a processing function, and you can read
incoming/outgoing packets.

- Sniffer’s **self.config** has several values and could be revamped. Base mode is meant
  to be a catch-all, but the filter ignores traffic on ssh ports; this was necessary due
  to the VPN setup on the NC State network, otherwise our database gets flooded with
  these packets.
- **save_packet()** could be refactored. Using a switch statement or abstracting
  **TCP/UDP/ICMP** sub-processing would reduce the messy look of the function.
- Currently, two data structures exist in Sniffer. **self.RECORD** is purely for
  testing; it contains all logs sent out from Sniffer. **self.PS_RECORD** is used for
  port scans. It is a dictionary of dictionaries, with the top level being IPs and
  bottom level being Ports. This allows us to watch for port scans across multiple IPs.
  - Recommend removing **self.RECORD** and adapting tests to use **self.PS_RECORD**.

### LogEntry

This is a simple object containing packet data. Sniffer creates a new LogEntry for each
packet it reads in and sends it off to our database.

- We did not get around to adding packet lengths, though this is trivial to add. In
  **Sniffer.save_packet()**, the length in bytes can be obtained through len(packet).

### PortListener

Contains a python socket, run by PortThreadManager. Upon receiving a packet on its
unique port, it responds with a custom payload, specified in senddata.json.

- As said before, this class currently creates python TCP sockets. It could easily be
  adapted to also handle UDP sockets.
- Further, the structure (a thread subclass acting on a certain network connection with
  a response) could be copied so it can respond to ICMP and other layer 3+ packets.

**ConfigTunnel** — Encrypted TCP interface that the management server uses to
communicate with honeypots to perform administrative tasks. The most important is
“reconfiguration”. This tunnel can also be used to run predefined python functions.

**Databaser** — Interface used by honeypot classes to communicate with our database.

**NmapParser** — This contains functionality that parses an Nmap file into a json config
file for use in a honeypot.

## APIs

[<span class="underline">Couchdb</span>](https://couchdb.apache.org/) - NoSQL database
where we store logs and alerts coming from honeypots. Full HTTP API can be used as
currently configured.

[<span class="underline">Passport.js</span>](http://www.passportjs.org/) - Framework for
authentication that is used to log users into our frontend app.

## Troubleshooting

You may have to manually delete docker images or volumes to get “fresh starts”. In most
cases, a “docker prune --all --volumes” will do the trick.

Developer setup on some systems has created timing issues between the honeypot images
and the couchdb image. We are not really sure how to fix this error at this time.

Some tests may fail on systems with lots of services already running. This is a config
difference in ports configured for tests and hosting real services on the development
machine.
