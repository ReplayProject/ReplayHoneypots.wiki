# Requirements 

This document is broken up into 3 major tasks: 
1. Adding features to the existing honeypots 
2. Create an automated configuration and deployment tool
3. Increase the number of supported protocols and data analytics capabilities for the management system.

# Task 1

In task 1, we will be adding the following features for to the existing honeypots:

**1.1**: The initial configuration of a honeypot shall be based on an Nmap scan of another system.  The honeypot should have no detectable differences from the other system.

**1.2**: Each honeypot shall have the following configuration options:
* **1.2.1**: Activation/deactivation of port/protocol simulation on a per port/protocol basis
* **1.2.2**: Configuration of IP address, hostname, MAC address
* **1.2.3**: Configuration of dynamic “payload” to be sent after successful connection
* **1.2.4**: Log collection and retention settings (e.g. whitelisting and local storage)
* **1.2.5**: Stretch Goal #1: The system may have the ability to obtain DHCP configuration

**1.3**: Each honeypot shall allow connections and simulate protocols from different layers
* **1.3.1**: Fully participate in layer 1-3 traffic to appear as normal network device
* **1.3.2**: Engage in TCP, UDP and ICMP traffic
* **1.3.3**: Replay recorded “payload” after successful connection (e.g. after TCP 3-way Handshake)
* **1.3.4**: Stretch Goal #2: Engage in commonly used encrypted protocols that Nmap supports, such as TLS

**1.4**: Each honeypot shall have data collection capabilities to be able to detect when it’s scanned or connected to and report the follow information to the central management system:
* Hostname
* Timestamp
* Source and destination port
* Protocol
* Source and destination IP
* Type of connection (e.g. 2-way Handshake only)

**1.5**: Each honeypot shall be able to detect and log all network traffic.  This includes: 
* **1.5.1**: Terminated TCP connection attempts 
* **1.5.2**: Dynamic Log creation and retention
* **1.5.3**: Exclusion of unnecessary logs through the “whitelisting” of specific network traffic or sources.

**1.6**: The Honeypots Management Interface, used for health monitoring, logging and configuration shall be hidden from adversaries’ scans (e.g. separate interface).

**1.7**: Stretch Goal #3, a single hardware instance or virtual machine should be able to execute more than one honeypot in parallel using different physical or virtual network interface.

**1.8**: Stretch Goal #4, Honeypots should be able to register with Microsoft Active Directory.
 
# Task 2

In task 2, we will be developing an automated configuration and deployment tool.

NFR1: This system shall be able to deploy honeypots on virtual hosts using all kinds of virtualization technologies and support a wide variety of hardware such as Server, Arduino Boards or Raspberry Pis

**2.1** The automated tool shall move the honeypot source files to the desired host. This including setting up the configuration path.  

**2.2** The automated tool shall configure virtual environment to run.  This includes installing needed libraries and setting privileges.

**2.3** The automated tool shall trigger payload generation, and generate mimicry of system.  

# Task 3

In task 3, we will be adding the following features to the honeypot management system:

**3.1** Honeypot Monitoring: Using MHN, create an overview of Honeypots that are deployed and display basic health/performance information (e.g. Online/Offline, Error Messages, Configuration).

**3.2 ** Log Collection: Using MHN, collect event logs from active Honeypots. Define and implement event log format that can be extended in later phases of the project. Make Logs available for collection by an external SIEM

**3.3 ** Alerting: Create Alerts based on collected Logs and present them in the MHN GUI. Define and implement an alert format that can be extended in later phases of the project. Make Alerts available for collection by an external SIEM. In order to prevent false positives, (What’s meant here?)

** 3.4 ** Configuration Management: Using MHN, create a way to centrally manage configuration of Honeypots. This function needs to support the viewing of configuration and allow for changes (e.g. change of payload, port or hostname), it also needs to support export and import of configuration
