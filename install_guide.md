Table of Contents

- [Getting Started](#getting-started)
- [Setting up the Repo & Config Setup](#setting-up-the-repo--config-setup)
- [Management System Initial Setup](#management-system-initial-setup)
  - [Docker Services](#docker-services)
  - [Command Line Interface](#command-line-interface)
- [Honeypot Initial Setup](#honeypot-initial-setup)
  - [Prepare for Honeypot Deployment](#prepare-for-honeypot-deployment)
  - [Docker Swarm Honeypot Deployment](#docker-swarm-honeypot-deployment)
  - [Baremetal Honeypot Deployment](#baremetal-honeypot-deployment)
- [Troubleshooting](#troubleshooting)
  - [Frontend Image Build Errors](#frontend-image-build-errors)
  - [Honeypot Deployment Error](#honeypot-deployment-error)
  - [Docker Images Not Updating](#docker-images-not-updating)

## Getting Started

This guide details how to install and set up this project. Honeypots need to be run on
debian-based linux machines that are separate from the management system. If you are
running the project without Docker, each Honeypot needs its own machine and the machines
need network access to the management server.

## Setting up the Repo & Config Setup

Steps to deploy a honeypot from scratch:

1. Before you start installing the project on a debian based system, make sure you have
   Git and Python3 installed.

   - [<span class="underline">Git - Downloads</span>](https://git-scm.com/downloads)

   - [<span class="underline">Python 3.0 Release</span>](https://www.python.org/download/releases/3.0/).

2. On the machine you wish to deploy the honeypot on, clone the repo

```sh
$ git clone https://github.ncsu.edu/engr-csc-sdc/2020SpringTeam18.git
```

3. Next, configure the credentials for the following aspects of the system. Optional
   locations are marked with the **DEV** tag. (The locations of the account configs are
   also marked with TODO statements)
   - Couchdb Admin Account - `docker-compose.yml`
     - **Lines 10 and 11**
   - Couchdb Additional Admin Accounts - `config/couch_defaults.ini`
     - **Lines 12 and 13**
   - Update the DB connection string in the following files: (**_Note, this uses the
     credentials from the previous 2 steps_**)
     - `service_deploy.sh` **line 15** - docker script to deploy honeypots
     - `docker-compose.override.yml` **line 49** (DEV) - service definitions for local
       development
     - `honeypots/honeypot/tests.py` **line 70** - file for running honeypot testing
   - Accounts for Replay Manager UI - config/frontend_auth.json
     - Use the management/frontend/passwordhash.sh file to generate password hashes for
       new users, and insert these into json document
   - Management CLI Accounts - Uses regular UNIX accounts for SSH access
     - Optionally, you can
       [<span class="underline">choose to give certain users permission</span>](https://docs.docker.com/engine/install/linux-postinstall/)
       to manage the docker engine instance (docker swarm)

```sh
$ sudo groupadd docker
$ sudo usermod -aG docker $USER
```

4 Next, you can configure the files in the “config” folder according to how you wish to
set up the system. Please see the developers guide for details on these config files.

## Management System Initial Setup

### Docker Services

1. Follow basic
   [<span class="underline">setup for a docker swarm</span>](https://dockerswarm.rocks/)

2. Check that swarm mode works with

```sh
$ docker node ls
```

3. Pull the github repo onto a host you want to act as a “manager”

```sh
$ git clone https://github.ncsu.edu/engr-csc-sdc/2020SpringTeam18.git
$ cd 2020SpringTeam18
```

4. With the repo, build the frontend so the docker container does not need to handle the
   source files. Ensure
   [<span class="underline">NodeJS and NPM are installed</span>](https://nodejs.org/en/)
   and the system has been tested with node **v13.12.0**.
   - Before build, update the public IP address in **package.json** to that of your
     machine.

```sh
$ cd management/frontend/
$ rm -rf .cache/ dist/    # optional cleanup from old builds
$ npm i --no-package-lock # (roughly 1:30 min)
$ npm run build           # (roughly 1 min)
```

5. Go back to the repo’s root folder and deploy a “throwaway” docker repository or use
   your own (_if using your own, change the image URIs in the docker-compose.yml file_)
   - Optionally, set up a **visualizer** service with ./viz_deploy.sh. This is
     reccomended.

```sh
$ cd ../..
$ ./registry_deploy.sh
```

6. Build the replay-manager and replay-honeypot docker images and push them to the
   registry

```sh
$ docker-compose build --parallel # (roughly 4 mins)
$ docker-compose push
```

7. Deploy the “**docker-compose.yml**” file for the
   [<span class="underline">couchdb</span>](https://couchdb.apache.org/),
   [<span class="underline">fauxton</span>](https://couchdb.apache.org/fauxton-visual-guide/index.html),
   and replay-manager services:
   - After running this script, wait until the
     [<span class="underline">`docker service ls` command</span>](https://docs.docker.com/engine/reference/commandline/service_ls/)
     shows all services as being replicated
   - You can check logs for a given service by using
     `docker service logs honey_replay-manager`
   - At this point, you should be able to see the replay manager service on port
     **8080**

```sh
$ ./stack_deploy.sh
```

### Command Line Interface

1. Add all hosts to “\~/.ssh/config” (optional, but makes life easier)

```sh
# .ssh/config
Host [host]
    HostName [ip]
    User [user]
...
```

2. Create an ssh key

```sh
$ ssh-keygen
Enter file in which to save the key($HOME/.ssh/id_rsa): [OPTIONAL]
Enter passphrase (empty for no passphrase): [OPTIONAL]
Enter same passphrase again: [OPTIONAL]
```

3. For each host, copy over your ssh key

```sh
$ ssh-copy-id [host]
[user]@[ip]’s password: [password for user]
```

4. Move to the CLI folder

```sh
$ cd management/cli
```

5. Install requirements

```sh
$ pip3 install -r requirements.txt
```

6. Move to the deployment folder

```sh
$ cd management/cli/deployment
```

7. Copy the honeypot code into a tar file

```sh
$ ./tar_generator.sh
```

## Honeypot Initial Setup

> (management system setup required for initial deployment)

### Prepare for Honeypot Deployment

_(if config files already exist, skip this section)_

1. Install requirements from “honeypots” folder

```sh
$ pip3 install -r requirements.txt
```

2. Locate the IP Address of the machine you would like to mimic.

3. Scan the machine with Nmap (or using existing scan output)

```sh
$ nmap -n -A -p0-65535 -oA honeypot\_mimic $IP_ADDR
```

4. Move the **honeypot_mimic.nmap** onto the honeypot machine you wish to deploy.

5. Parse ports from the Nmap scan needed to configure a honeypot. This command parses
   the Nmap file and creates a custom config file that will be used when deploying the
   honeypot.

```sh
$ python3 NmapParser.py honeypot_mimic.nmap
```

6. Capture a PCAP file of how each port responds when they are interacted with on the
   machine you want to mimic.

   - Wireshark is a great tool to use for creating a PCAP file. It can be found at
     [<span class="underline">https://www.wireshark.org/\#download</span>](https://www.wireshark.org/#download)

7. Search through the PCAP file by hand and find where each port is being interacted
   with

8. Extract the raw bytes of the response and copy them into a Json file. Refer to
   `config/senddata.json` as an example.

9. Put the path of the file you just created into the properties file under the
   attribute **pcap_data_file**. The properties file is located at
   **config/properties.cfg**

   - _Pay attention to the path of this file, as it is different for a docker or bare
     metal install._

10. Run the honeypot:
    - This command uses a connection string that was setup in “Setting up the Repo &
      Config Setup” step 3

```sh
$ sudo DB_URL=”[connection string]” python3 PortThreadManager.py
# or
$ sudo DB_URL=”[connection string]” PortThreadManager.py -n [location of nmap file]
```

This command will create your honeypot with the custom ports from the Nmap file and
custom responses from the pcap file.

### Docker Swarm Honeypot Deployment

_(honeypot initial setup required to continue)_

0. _Make sure you have already built & pushed the docker image **replay-honeypot** with
   the following command_

```sh
$ docker image ls; echo -e '\\n'; curl 127.0.0.1:5000/v2/_catalog
```

1. Create
   [<span class="underline">docker configs</span>](https://docs.docker.com/engine/swarm/configs/)
   for the honeypots (this will set the **TAG** env variable based on current time)

```sh
$ . create_configs.sh
```

2. Deploy the honeypot(s). Optionally, pass in the
   [<span class="underline">number of swarm workers</span>](https://docs.docker.com/engine/swarm/how-swarm-mode-works/nodes/)
   you want to deploy a honeypot on.

```sh
$ ./service_deploy.sh 2
```

3. There are four ways to check the status of your swarm:
   1. Check the alerts database at
      [<span class="underline">http://localhost:5984:/\_utils</span>](about:blank)
   2. Check the management frontend on port **8080** to see the uptime alerts from the
      honeypots
   3. Check the visualizer for the swarm on port **8082**
   4. Run the following commands to see the status of all the swarm services:

```sh
# see services status
$ docker service ls
# see logs coming back from all honeypots
$ docker service logs replay-honeypot -f
```

Everything should be running at this point. Refer to the **Developers Guide** for more
info or continue reading to see how to deploy honeypots without using Docker.

### Baremetal Honeypot Deployment

1. After setting up the management system and a virtual machine, go to “management/cli”

2. Add a host by running the following command:

```sh
$ python3 replay_cli.py addhost
```

3. Fill out the following information when prompted:

   - **Hostname** - the id of this host on the CLI
   - **Username** - the username you use on the host machine
   - **IP Address** - the IP address of the host machine
   - **Port** - the port of the ssh server on the host machine
   - **SSH Key** - the path to the ssh key created for this machine

4. Submit the information and install the honeypot by running:

```sh
$ python3 replay_cli.py installhoneypot
```

1. Select the host you just added and fill out the following information when prompted:

   - **Tar File**: Path to tar file containing the honeypot repository

2. Submit the information and start the honeypot by running:

```sh
$ python3 replay_cli.py starthoneypot
```

3. Select the host you just installed a honeypot on and fill out the following
   information when prompted:

   - **Database URL**: The url to the management database
   - **Password for\[Username\]@\[IP Address\]**: The password set up for the virtual
     machine

4. The honeypot on the host will then start and connect to the management server.

## Troubleshooting

### Frontend Image Build Errors

If you get errors during a docker image build for replay-manager, ensure that the file
“**package-lock.json**” was not created in the “management/frontend” folder. This file
causes dependency issues when copied into the docker image.

### Honeypot Deployment Error

If deployment seems to be having issues starting up honeypots, check that all your
config files have the right values (particularly the **pcap_data_file** attribute in
**honeypot.cfg**).

### Docker Images Not Updating

If code changes are not being reflected in your docker builds, there are a few things
that can be done to address it. Docker images can be
[<span class="underline">built</span>](https://docs.docker.com/engine/reference/commandline/build/)
with the “--no-cache” options, or you can remove docker caches, images and, volumes from
the whole machine with the following command:

```sh
$ docker system prune --all --volumes --force
```
