## Summary
Deployment has been one of the quite difficult parts of this project. As of Iteration 2, we have shifted to using Docker to handle the creation, distribution, and management of images of our code. For more details on how Docker works see these links:
- [Compose File](https://docs.docker.com/compose/compose-file/)
- [Compose Build](https://docs.docker.com/compose/reference/build/)
- [Configs](https://docs.docker.com/engine/swarm/configs/)
- [Stack Deploy](https://docs.docker.com/engine/swarm/stack-deploy/)

## Design
Docker allows us to split the different responsibilities of the system into separate containers. Right now we use a number of services (most of which are defined in detail in `docker-compose.yml`). Only the docker prefixed with "replay-" are managed by this codebase/team.

### Replay-Manager
This service serves the frontend of our management interface, along with the authentication server.
### Replay-Honeypot
This service runs the honeypot code and reports logs to a configurable [couchdb endpoint](https://couchdb.apache.org/).
### CouchDB (external)
This service runs the database(s) for the project. Honeypots can be configured to write logs directly to the management system's couchDB, or to have a couchdb instance locally which will [replicate](https://docs.couchdb.org/en/stable/replication/intro.html) logs to the management sytem.

  > Documentation for this feature coming soon.
### Fauxton (external)
This service runs a [GUI interface](https://couchdb.apache.org/fauxton-visual-guide/index.html#using-fauxton) for the couchdb instance it is configured to connect to. This would most likely be **disabled** in a production environment.

### Viz (external)
This service runs a website that allows us to check in on the state of the docker swarm at a glance. It would probably be **disabled** in a production environment.

This is a screenshot of the interface the [visualizer service](https://github.com/dockersamples/docker-swarm-visualizer) produces when a sample deployment is up and running.

![Container Arch](images/container-services.png)

## Architecture Summary
```
replay-cli & docker manage nodes in a docker swarm.

replay-honeypots scan configured ports/interfaces and report logs to couchdb databases.

replay-manager provides a GUI interface to browse and export collected logs.
```

## Scripts / Files
- `docker-compose.yml` - production environment definitions
- `docker-compose.override.yml` - development environment definitions
- `stack_deploy.sh` - deploy docker-compose definition
- `service_deploy.sh` - deploy replay-honeypot service
- `teardown.sh` - teardown production definition & replay-honeypot service, and remove db data
- `viz.yml` - definition of vizualizer service
