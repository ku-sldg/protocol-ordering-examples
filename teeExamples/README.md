# Trusted Execution Environment Attestation Through a Cloud Proxy

Investigates the relative strength of direct Trusted Execution Environment (TEE) attestation and proxy-mediated attestation.

## Target platform

| Component | Place | Role | Corruptible | Depends on |
| --- | --- | --- | --- | --- |
| `rtm` | `hw` | Hardware root of trust for measurement | no | |
| `swk` | `sw` | Secure-world kernel | yes | |
| `appm` | `sw` | TEE-resident application measurer | yes | `swk` |
| `nwk` | `nw` | Normal-world kernel | yes | |
| `rtlib` | `nw` | Attestation client library, shipped in the proxy service's SDK | yes | `nwk` |
| `app` | `nw` | The application being attested | yes | |
| `pxy` | `atp` | Cloud proxy service | yes | |


## Protocols

| Name | Protocol | Description |
| --- | --- | --- |
| `P1` | `ms(rtm,appm) +<+ ms(appm,app)` | Direct TEE |
| `P2a` | `ms(pxy,rtlib) +<+ ms(rtm,appm) +<+ ms(appm,rtlib) +<+ ms(rtlib,app)` | Proxy checks the library before the TEE runs |
| `P2b` | `ms(rtm,appm) +<+ ms(pxy,rtlib) +<+ ms(appm,rtlib) +<+ ms(rtlib,app)` | Proxy checks the library after the root of trust measures the TEE |
| `P2c` | `ms(rtm,appm) +<+ ms(appm,rtlib) +<+ ms(pxy,rtlib) +<+ ms(rtlib,app)` | Proxy checks the library after the TEE measures the library |
| `P2d` | `ms(rtm,appm) +<+ ms(appm,rtlib) +<+ ms(rtlib,app) +<+ ms(pxy,rtlib)` | Proxy checks the library after the library measures the application |
| `P3` | `ms(rtm,appm) +<+ ms(appm,rtlib) +<+ ms(rtlib,app)` | Library-mediated, without the proxy |


## Adversary action orderings

Corrupting normal-world components is easier than corrupting secure-world components.

| Name | Judgments | Description |
| --- | --- | --- |
| `Counterpart` | `c(nwk)`$\trianglelefteq$`c(swk)`,  `c(rtlib)`$\trianglelefteq$`c(appm)` | Each normal-world component is at most as difficult to corrupt as its secure-world counterpart |
| `Kernel` | `c(nwk)`$\trianglelefteq$`c(appm)`,  `Counterpart` | The normal-world kernel is at most as difficult to corrupt as every secure-world component |
| `World` | `c(rtlib)`$\trianglelefteq$`c(swk)`,  `Kernel` | Every normal-world component is at most as difficult to corrupt as every secure-world component |


## Verdicts

| Verdict | Adversary Ordering | Description |
| --- | --- | --- |
| `P2a` $\leftrightarrow$ `P2b` $\leftrightarrow$ `P2c` | All | Where the proxy checks the library makes no difference, as long as the check comes before the library measures the application |
| `P2a` $\rightarrow$ `P2d` | All | Checking the library after it measures the application is better than checking it early |
| `P2a` $\leftrightarrow$ `P3` | All | An early proxy check adds nothing |
| `P2d` $\leftarrow$ `P3` | All | A late proxy check strengthens library-mediated attestation |
| `P1` $\leftarrow$ `P3` | All | Routing through the library is worse than direct TEE |
| `P1` $\leftarrow$ `P2a` | All | An early proxy check does not recover the loss |
| `P1` $\parallel$ `P2d` | `Counterpart` | Comparing only counterparts, a late proxy check makes the proxy route incomparable to direct TEE |
| `P1` $\leftarrow$ `P2d` | `Kernel`, `World` | Once the normal-world kernel is at most as difficult to corrupt as the TEE, even a late proxy check is worse than direct TEE |

## Reproducing
```
(cd scripts/ ; bash setup.sh teeExamples)
make
```