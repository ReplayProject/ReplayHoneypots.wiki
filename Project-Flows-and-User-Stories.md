#  Project Flows

We decided the best way to approach the implementation of this system was to break our requirements into end-to-end flows between the user and the other parts of our system.

**Flow 1**: TCP/UDP on closed port --> Activity is logged on honeypot --> Logs are sent to management system

**Flow 2**: User requests configuration changes for honeypot --> Honeypot is changed --> Responds to the management system

**Flow 3**: User requests a honeypot to be deployed --> Management system connects to host --> Honeypot is installed --> Responds to the management system

**Flow 4**: User requests metrics of deployed honeypot --> Honeypot responds to management system

**Flow 5**: Honeypot experiences error/attack --> Logs the error/attack --> Reports to Management system with alert

![4 Flows](./images/4-flows.png)
> Here are 4 of these flows diagrammed out

# User Stories

US1: The rogue agent performs a port scan of one of our honeypots.  The honeypot that is being scanned logs this activity. These logs are sent to the management system. The user of the management system can then view these logs.

US2: The end user wants to make configuration changes to a currently deployed honeypot. The user specifies the configuration options that they wish to change. These options are sent to the honeypot. The honeypot attempts to make these configuration changes and then responds to the management system with its status.

US3: The end user requests a honeypot to be deployed. They select the desired deployment options and press deploy. The management system connects to a host and sets up the environment to deploy the desired honeypot. As part of this setup, the honeypot is registered with the management system and can be viewed through the web interface. The honeypot reports its status back to the end user once it has been fully deployed.

US4: The user opens the web interface of the management system. The user requests to view metrics of a specific honeypot. These metrics are retrieved from the honeypot and displayed to the user.

US5: A rogue agent attacks a currently deployed honeypot. The honeypot logs this attack and stores the log locally.  The honeypot sends this log to the management system and alerts the user of a current attack.

US6: A currently deployed honeypot stops unexpectedly.  The honeypot logs this error locally and sends its to the management system. The user is then alerted of the current issues.
