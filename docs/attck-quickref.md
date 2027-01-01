# MITRE ATT&CK Quick Reference

Condensed Enterprise tactics. For technique details see
https://attack.mitre.org.

## 14 Enterprise Tactics
| # | Tactic | ID | What it covers |
|---|---|---|---|
| 1 | Reconnaissance | TA0043 | Pre-attack info gathering |
| 2 | Resource Development | TA0042 | Infrastructure, tooling |
| 3 | Initial Access | TA0001 | Enter the network |
| 4 | Execution | TA0002 | Run code |
| 5 | Persistence | TA0003 | Maintain access |
| 6 | Privilege Escalation | TA0004 | Gain higher privs |
| 7 | Defense Evasion | TA0005 | Avoid detection |
| 8 | Credential Access | TA0006 | Steal credentials |
| 9 | Discovery | TA0007 | Map the environment |
| 10 | Lateral Movement | TA0008 | Move within network |
| 11 | Collection | TA0009 | Gather data of interest |
| 12 | Command and Control | TA0011 | C2 channel |
| 13 | Exfiltration | TA0010 | Steal data |
| 14 | Impact | TA0040 | Disrupt / destroy |

## Techniques commonly seen in web-app pentests
| ID | Technique |
|---|---|
| T1595 | Active Scanning |
| T1588.002 | Obtain Capabilities: Tool |
| T1190 | Exploit Public-Facing Application |
| T1059 | Command and Scripting Interpreter |
| T1078 | Valid Accounts |
| T1087 | Account Discovery |
| T1552 | Unsecured Credentials |
| T1110 | Brute Force |
| T1539 | Steal Web Session Cookie |

## Mapping findings → techniques
1. What did the attacker do? (action)
2. What is the technique category? (T-ID)
3. What tactic does it belong to? (TA-ID)
4. What's the detection signal? (for blue team)

## Navigator layer format
```json
{
  "name": "engagement-<target>",
  "versions": { "attack": "18", "navigator": "4.9" },
  "domain": "enterprise-attack",
  "techniques": [
    { "techniqueID": "T1190", "score": 1, "comment": "SQLi in /api/users" }
  ]
}
Import into https://mitre-attack.github.io/attack-navigator/

Detection coverage — questions to ask
Does a rule exist for this technique?

What's the false-positive rate?

Where does the data come from (EDR, network, auth logs)?

What's the gap?
