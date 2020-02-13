# Requirements 

This document is broken up into 3 major tasks: 
1. Adding features to the existing honeypots 
2. Create an automated configuration and deployment tool
3. Increase the number of supported protocols and data analytics capabilities for the management system.

---------------------------------------
# Task 1

In task 1, we will be adding the following features for to the existing honeypots:

**1.1** The initial configuration of a honeypot shall be based on a Nmap scan of another system.  The honeypot should have no detectable differences from the other system. 

**1.2** Each honeypot shall have the following configuration options:
* **1.2.1** Activation/deactivation of port/protocol simulation on a per-port/protocol basis ( Task 2 )
* **1.2.2** Configuration of IP address, hostname, MAC address (?)
* **1.2.3** Configuration of dynamic “payload” to be sent after successful connection ( Task 2 )
* **1.2.4** Log collection and retention settings (e.g. whitelisting and local storage) ( Done )
* *1.2.5*: Stretch Goal #1: The system may have the ability to obtain DHCP configuration 

**1.3** Each honeypot shall allow connections and simulate protocols from different layers
* **1.3.1** Fully participate in layer 1-3 traffic to appear as a normal network device (Boz)
* **1.3.2** Engage in TCP, UDP, and ICMP traffic (Boz)
* **1.3.3** Replay recorded “payload” after successful connection (e.g. after TCP 3-way Handshake) ( Done )
* *1.3.4*: Stretch Goal #2: Engage in commonly used encrypted protocols that Nmap supports, such as TLS

**1.4** Each honeypot shall have data collection capabilities to be able to detect when it’s scanned or connected to and report the following information to the central management system:
* Hostname ( Done )
* Timestamp ( Done )
* Source and destination port ( Done )
* Protocol ( Dont have )
* Source and destination IP ( Done )
* Type of connection (e.g. 2-way Handshake only) (Boz) ( Dont have )

**1.5** Each honeypot shall be able to detect and log all network traffic.  This includes: 
* **1.5.1** Terminated TCP connection attempts  (Boz)
* **1.5.2** Dynamic Log creation and retention
* **1.5.3** Exclusion of unnecessary logs through the “whitelisting” of specific network traffic or sources. ( Done with IP ) ( Check with Sponsors )
* **1.5.4** As unexpected network and on-device conditions arise, the system will log these concerns and alert the user. In other words, the system shall be resilient. ( Zach w/ Boz ) 

**1.6** The Honeypots Management Interface, used for health monitoring, logging and configuration shall be hidden from adversaries’ scans (e.g. separate interface).

*1.7*: Stretch Goal #3, a single hardware instance or virtual machine should be able to execute more than one honeypot in parallel using different physical or virtual network interfaces.

*1.8*: Stretch Goal #4, Honeypots should be able to register with Microsoft Active Directory.
 
---------------------------------------
# Task 2

In task 2, we will be developing an automated configuration and deployment tool.

**2.1** The automated tool shall move the honeypot source files to the desired host. This including setting up the configuration path.  

**2.2** The automated tool shall configure the virtual environment to run.  This includes installing needed libraries and setting up privileges.

**2.3** The automated tool shall trigger payload generation, and generate mimicry configuration for the target system.  

**2.4** The automated tool shall integrate with the MHN deployment process. This includes using MHN's storage of deployment/registration scripts.
* **2.4.1** This requirement includes the viewing and modification of deployment configuration options. For example, a user may want to update the general capabilities of the honeypot or set a default payload type.
* **2.4.2** The automated system shall support the management and usage of multiple configurations

---------------------------------------
# Task 3

In task 3, we will be adding the following features to the honeypot management system:

**3.1** Honeypot Monitoring: The system shall display an overview of deployed Honeypots as well as performance information (e.g. Online/Offline, Error Messages, Configuration).

**3.2** Log Collection: The system shall collect logs from active Honeypots. Logs should be implemented in a flexible format (to be fleshed out later) that may change based on future needs. Logs shall be available for collection by an external SIEM.

**3.3** Alerting: The system shall display alerts based on collected logs and present them in the MHN GUI. Alerts should be implemented in a flexible format (to be fleshed out later) so that they may change in the future. Alerts shall be available for collection by an external SIEM.

**3.4** Configuration Management: Honeypots shall be centrally managed through one interface, allowing viewing of configurations and changing of individual honeypots. Additionally, this should allow for the importing/exporting of configuration setups.

---------------------------------------
# Non-Functional Requirements

* NFR1: This system shall be able to deploy honeypots on virtual hosts using all kinds of virtualization technologies and support a wide variety of hardware such as Server, Arduino Boards or Raspberry Pis

* NFR2: The system shall be resilient to faults and a variety of network conditions. This means that errors will be logged for later analysis and the end-users will be notified when things are not working as expected.

* NFR3: The system shall not unnecessarily bog down the machines they are deployed on.

* NFR4: The system shall be designed with modularity in mind so that future additions to the codebase will be easier and more straightforward to make.

