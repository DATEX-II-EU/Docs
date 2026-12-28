# Exchange modelling framework

## Overview

The model driven approach is chosen to describe exchange: this leads to describe exchange systems by means of abstract models which are named platform independent model (PIM), in which modelling of exchange features is done by describing interaction among systems and subsystems as exchange patterns (EP). These interactions implement system capabilities as features which fulfil exchange requirements requested by specific business scenarios which are used to describe specific uses of exchange.

## Business scenarios and functional exchange profile

This document is based on business scenarios, i.e. a high-level description of the interactions that can exist within a system being analysed or between the system and external entities (called actors) in terms of business functions. Business scenarios are derived from application requirements on useful business information needed and on technical capabilities enabled by available technologies. FEPs are identified to ensure interoperable services with the restriction of determining one FEP per business scenario for a specific exchange pattern, which are abstract model of available technical platforms.

One business scenario can be supported by more then one FEP which can be enabled by several EP (Figure 3).

[![Business scenario and Functional Exchange Profiles](<https://docs.datex2.eu/exchange-2026/images/image007.png>)](<https://docs.datex2.eu/exchange-2026/images/image007.png>)

Figure 3 – Business scenario and Functional Exchange Profiles

This version of the document addresses the following business scenarios:

- Information delivery,
- Collaborative ITS services.

Other business scenarios can be developed in future versions using the same methodology.

## Requirements, features and exchange patterns

Requirements can vary depending on data exchange applications, i.e. use cases to be fulfilled, so there are many reasons to consider or not any requirement based both on the gathering of data at supplier system and the usage of the delivered data in the client.

Requirements address the following items:

- Information provision,
- Communications,
- Security,
- Financial aspects.

Exchange is defined through enabling features which fulfils data exchange requirements.

Many possible technical exchange platform are possible, each of which can enable subset of requirements in different ways. To be interoperable a client and a supplier shall implement the same platform with the same pattern. Allowing a wide variety of possible exchange patterns, the best suitable for an use case application is chosen, in order to fulfils the needed set of requirements.

Based on the requirements of a specific business scenario selected for application use cases implementation, a set of appropriate exchange features shall be combined into a FEP.

The following schema in Figure 4 represent the domains of PIM and PSM introducing exchange pattern (EP) and FEP.

[![Business scenario and Functional Exchange Profile (FEP)](<https://docs.datex2.eu/exchange-2026/images/image008.png>)](<https://docs.datex2.eu/exchange-2026/images/image008.png>)

Figure 4 – Business scenario and Functional Exchange Profile (FEP)
