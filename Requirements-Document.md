# Project Tasks

The purpose of this project is to complete the following 3 major tasks:
1. Add features to the existing honeypots 
2. Create an automated configuration and deployment tool
3. Create a centralized honeypot management to report various metrics for statistical analysis

# Requirements related to Honeypot improvements
> checks as of 3-25 reflect an MVP status for a given requirement

**1.1** The system shall be configured with an Nmap scan and set of payloads.
- [x] **1.1.1** The system shall extract open port numbers from an Nmap scan file.
- [ ] **1.1.2** The system will bear no differences from the mimicked host when scanned with Nmap.
- [x] **1.1.3** Interacting with mimicked services will return preconfigured payloads.


**1.2** Each honeypot shall have the following configuration options:
- [x] **1.2.1** Each open port on the system shall be able to be activated and deactivated.
- [ ] **1.2.2** The system shall allow logging to be toggled for each open port on it.
- [ ] **1.2.3** The system shall allow logging to be toggled for each supported protocol.
- [x] **1.2.4** The system shall allow configuration for the IP address of a honeypot
- [ ] **1.2.5** The system shall allow configuration for the MAC address of a honeypot
- [x] **1.2.6** The system shall allow configuration for the hostname of a honeypot
- [x] **1.2.7** The system shall allow configuration of payloads to be sent after a successful connection on each open port 
- [ ] **1.2.8** The system shall allow configuration of payloads to be sent after successful connection for each supported protocol
- [x] **1.2.9** Log collection and retention settings (e.g. whitelisting and local storage)


**1.3** Each honeypot shall allow network connections
- [x] **1.3.1** Replay recorded “payload” after successful connection (e.g. after TCP 3-way Handshake) on specific port and protocol

**1.4** Each honeypot shall collect metadata from TCP/UDP packets and send it to a central management server. This metadata includes Hostname, Timestamp, Source and destination port, Protocol, Source and destination IP, Source and Destination MAC, type of connection (e.g. 2-way Handshake only)
- [x] **1.4.1** The system shall detect & log when a connection is attempted on an open port
- [x] **1.4.2** The system shall detect & log when a connection is attempted on a closed port


**1.5** The honeypot system shall be able to detect and log network traffic. This traffic includes, but is not limited to: TCP, UDP, ICMP.
- [x] **1.5.1** The system shall record logs of traffic locally and send logs to the management server at runtime (logs get created and sent to the management server upon creation, as well as stored on-device).
- [x] **1.5.2** The system will be configurable to allow the exclusion of unnecessary logs through the “whitelisting” of specific network traffic or sources.
- [ ] **1.5.3** As unexpected network and on-device conditions arise, the system will log these concerns and alert the user. In other words, the system shall be resilient.
 
# Requirements related to Automated Configuration and deployment tool

**2.1** The deployment system shall allow a user to select a visible host for honeypot deployment. 

**2.2** The deployment system shall copy and set up the project’s repository on the specified host.
- [ ] **2.2.1** The deployment system shall configure a virtual environment for the honeypot’s code. 
- [ ] **2.2.2** The deployment system shall install all required libraries and check/setup needed privileges for the codebase to run successfully.
- [ ] **2.2.3** The deployment system shall generate configuration files for the specific device it is deploying a honeypot on.
- [ ] **2.2.4** The deployment system shall synchronize the honeypot’s clock with the management server
- [ ] **2.2.5** The deployment system shall setup ssh keys so that the management system may access the honeypot at a later time

**2.3** The deployment system shall allow the user to review the output of the setup process  
- [x] Viewing successful output of the setup

**2.4** The deployment system shall allow the user to modify configuration options for the honeypot after the provisioning process

# Requirements related to Honeypot management system

**3.1** Honeypot Monitoring: The system shall display an overview of deployed Honeypots as well as performance information
- [ ] **3.1.1** Online/Offline statuses
- [ ] **3.1.2** Recent Error Messages

**3.2** Log Collection: The system shall accrue logs received from active Honeypots.
- [ ] **3.2.1** Log Collection: The system shall provide an interface to make logs available for collection by an external Security Information and Event Management (SIEM).

**3.3** Alerting: The system shall display alerts based on collected logs and present them in the RePlay Management GUI. 
- [ ] **3.3.1** Alerting: Alerts shall be available for collection by an external SIEM.

**3.4** Configuration Management:
- [x] **3.4.1** Honeypot logs shall be centrally collected and made accessible through the frontend GUI.
- [ ] **3.4.2** Honeypot status shall be centrally collected and made accessible through the frontend GUI.
- [ ] **3.4.3** Honeypot health metrics shall be centrally collected and made accessible through the frontend GUI.

# Overall Stretch Goals

**SG1**: The honeypot system shall be able to obtain DHCP configuration from its network environment.

**SG2**:  The honeypot system shall engage in commonly used encrypted protocols that Nmap supports, such as TLS.

**SG3**: The honeypot system shall be deployable multiple times on the same hardware or virtual machine (A user should be able to execute more than one honeypot in parallel using different physical or virtual network interfaces).

**SG4**: The honeypot system should be able to register with Microsoft Active Directory.

# Nonfunctional Requirements

**NFR1**: This system shall be able to deploy honeypots on a variety of hardware such as (but not limited to) Virtual Machines, Raspberry Pis, or physical servers

**NFR2**: The system shall utilize more than 10% of CPU capacity. This is to allow multiple honeypots to be deployed on the same host.

**NFR3**: The Honeypot’s management interface shall be hidden from adversaries’ scans. More concretely, the administrative traffic of the system can be routed over a specific network interface through the system’s configuration options.


