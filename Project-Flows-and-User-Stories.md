#  Project Flows

We decided the best way to approach the implementation of this system was to break our requirements into end-to-end flows between the user and the other actors in our system.

Flow 1: TCP/UDP on closed port --> Activity is logged on honeypot --> Logs are sent to management system

Flow 2: User requests configuration changes for honeypot --> Honeypot is changed --> Responds to the management system

Flow 3: User requests a honeypot to be deployed --> Management system connects to host --> Honeypot is installed --> Responds to the management system

Flow 4: User requests metrics of deployed honeypot --> Honeypot responds to management system

Flow 5: Honeypot experiences error/attack --> Logs the error/attack --> Reports to Management system with alert

# User Stories