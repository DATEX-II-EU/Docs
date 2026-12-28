# Annex L (informative) Cybersecurity Reference Architecture Model and Building Blocks

## L.1 Introduction

Cybersecurity, or shortly security, is nowadays usually referenced as a *Cross-Cutting Concern,* explicitly to describe that cybersecurity is a *process* supported by specific technical countermeasures that span over different abstraction layers, from the technical to the business. Moreover, the concept known as *defence in depth,* prescribes to architect countermeasures to provide security even if one of the countermeasures fail. However, choosing and defining such processes and the related technical countermeasures, is an error-prone activity that is often left to the talent of the Cybersecurity practitioners, which is per se a scarce resource. This annex prescribes technical building blocks that are defined to mitigate specific cybersecurity risks, allowing the definition of context-and use cases-dependent interoperable specifications.

Being a Cross-Cutting Concern, cybersecurity countermeasures are defined at various levels by international standards. In this document, the following will be used.

- ISO 27001:2022 and ISO 27002:2022, defining the governance of the Cybersecurity (ISO 27001) with technical description on how to implement the requirements (ISO 27002) identified.
- MITRE ATT&CK: a repository of techniques and tactics historically used in real world observations, on events pursued by threat actors.

To create technical specifications for Datex II-based exchanges, this annex introduces a methodology that groups the building blocks's cybersecurity aspects to create a Security Architecture, tailored for the Datex II exchange under analysis. Providing such rigorous approach to the Datex II methodology is defined by means of *Enterprise Architecture, EA.* The concept of EAs, defined in ISO 42010:2022 as the set of *fundamental concepts or properties of a system in its environment embodied in its elements, relationships, and in the principles of its design and evolution*, facilitate stakeholders in increasing their domain knowledge and enable managers to take informed business decisions. Enterprise Architecture describe the system at different levels, either independent or dependent from the technology. This is achieved using the building blocks*,* documentational artifacts wrapping security countermeasures, and used to compose Datex II projects in both PIM and PSM.

## L.2 Enterprise Architecture, Viewpoints and Views

Enterprise Architecture (EA) is the organising logic for business process and IT infrastructure, reflecting the integration and standardisation requirements of the firm's or project's operating model[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#2]. An EA is a description and a representation of a system in terms of frameworks, models, and blueprints which are diagrams, schema, or other visualization of the architecture at the conceptual, logical, and physical level. An architectural approach to system analysis and design defines a rigorous and repeatable methodology to define which are the system components and the rules for their interaction, to understand how the system works and what are the requirements for obtaining a desirable behaviour. Some models produced by EA are prescriptive, in the sense that the design activities define how the system shall be; other models are descriptive in the sense that they describe how the system is. Usually, the activities of system design rely on a *Reference Architecture (RA),* which is a conceptual model providing the template to represent an *Enterprise Architecture* in a particular domain.

Central to the Datex II, are the architectural constructs of *viewpoint* and *view*, which is borrowed from ISO 42010:2022. A view is defined as a part of an Architecture Description that addresses a set of related concerns and it is tailored for specific stakeholders[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#3]. A view is specified by means of a viewpoint, which prescribes the concepts, models, analysis techniques and visualizations that are provided by the view.

A *Reference Architecture* provides a generic template for solution architectures, usually targeted at dealing with a particular domain. Addressing Cybersecurity straight in the Reference Architecture is a form of *Security by Design* since the concern is dealt with straight from the initial definition of the technical solution of the system. Therefore, Cybersecurity should be a compelling concern for Reference Architecture, to allow the architects to develop a Solution Architecture from a template which can be considered secure. A reference architecture is usually composed of *building blocks* which are both architectural assets wrapping specific functionalities, collect business data, application and technology requirements used at design level (*Architectural Building Block, ABB),* and assets defining the implementation and technology requirements for interoperability *(Interoperability Building Block, IBB).* Details of building blocks are defined in the next Section.

## L.3 The Security Architecture Framework

According to ISO/IEC 42010, an "architecture framework establishes a common practice for creating, interpreting, analyzing, and using architecture descriptions within a particular domain of application or stakeholder community". In this section, the community is bound to the DatexII users, architects, and developers, with a specific focus on Cybersecurity. The description will be performed in using the Archimate formalism.

- Section "Archimate" will briefly introduce the formalism used (that will be further detailed when discussing about other Frameworks in Section *Mapping with other architectures* for DSA).
- Section "Building Blocks" defines the concept of Building Blocks, their syntax and semantics
- Section "Architecture Principles" describes the principles in which the Security Architecture Framework is built upon
- Section "The Metamodel" will describe the language and the architectural principles.
- Section "Architecture views" is used to describe the point of view of the architecture for the different stakeholders (developers, system integrators, etc.).

### L.3.1 Building Blocks

This annex defines two types of building blocks: Architecture Building Blocks (ABB) and Interoperability Building Blocks (IBB)[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#4]. A building block is defined as follows.

- A package of functionality defined to meet the business needs across a domain,
- It has a defined boundary and offers services that are generally recognizable by domain experts (Notably, the concept of "defined boundary" guarantees, to some extent, the *technological sustainability* of the architecture. When an architecture is composed by many BB, if the technological evolution of a single building block is limited to its boundary, it will create evaluable impacts in the overall system design)
- It may interoperate with other, inter-dependent building blocks, creating a *composable enterprise architecture;*
- It considers implementation and usage, and evolves to exploit technology and standards;
- It may be assembled from other building blocks.

The ABB and IBB are categorized as follows:

- Architecture Building Block, ABB, as an abstract component that captures architecture requirements and directs and guides the development of interoperability building blocks. The subset of all available ABBs which describes a system from high level perspective is named *reference architectural template, RAT*
- Interoperability Building Block, IBB. It is a concrete element which provides implementation details of a specific technology or a design pattern, or a profile of a standard or norm, which is devoted to implement a specific security countermeasure. The subset all available IBBs defines the requirements that the implementation SHALL follow, and it is named *Interoperability Technological Template (ITT)*

Briefly, the ABBs are used as a method to describe the security countermeasure of a specific system, while the IBB are derived from the high-level RAT implementing specific technology and guiding the implementation and the deployment.

A typical ABB has the following format:

- **Name** (e.g. Accountability ABB), which briefly describes the aim of the ABB
- **Rationale**, what this ABB provides. It is a description of the technology, or architectural pattern, which is provided by the ABB
- **Tag** (one of AVAILABILITY, CONFIDENTIALITY.\*, etc). Notably, Datex II *features* are included (as defined in the exchange PIM, and they are: *client identification, supplier identification, integrity, confidentiality, state the intended recipient, client authentication, supplier authentication, client authorization, non-repudiation)*. These tags are used by the methodology (see below) in order to refer to the ABB when deriving the RAT
- **Generic Requirements** It is the set of the requirements that the ABB imposes. The format of the requirements is as in the following example

| Brief name | Description | Variability Point |
| --- | --- | --- |
| AccountabilityABB-1-L | The System SHALL perform operation |  |
| AccountabilityABB-2-T | The system SHOULD implement the service | Use this option only if the system is under control |

A requirement is indicated uniquely by the ABB name, a incremental number, and a suffix, where **L** stands for legal requirement (e.g., coming from a national legislation), **T** means technical. The variability point (available only when the prescription level is SHOULD or SHOULD NOT), further suggests (but not prescribe) guidance

- **Views**. An ABB view may be viewed by different stakeholders, for instance a IT architect, or a traffic manager. They are interested in different aspects. In addition to the architecture views (see below), ABB may have specific interest views to explain with various angles, what the ABB provides
- **Related ABB**: indicates ABBs that are related to the functionality, and they should be considered for implementation
- **Threat mitigation (MITRE):** list of threats mitigated and addressed by this ABB, according with the MITRE Tactics, Techniques, and Procedures from MITRE
- **Controls implemented:** the list of ISO 27001 and similar controls that this ABB satisfy.
- **Used by**: List of RATs which are using this ABB
- **Done Checklist**: a checklist to do in order to be sure that the ABB has been implemented correctly – this can be mutuated as a "Definition of Done" in Agile environments
- **IBB**: the list of IBB that realize this ABB

A typical IBB has the following format:

- **Name:** similarly, to the name of an ABB, it contains both a description and a code
- **Rationale:** description of the technology and rationale why the technology has been chosen
- **Requirements:** the list of requirements implemented by this IBB in the same notation as ABB
- **Similar IBB and Dependencies:** a list of IBB which provide similar functionalities, and a list of IBBs that must be implemented in order to attain the security countermeasure defined in this IBB
- **Known Use:** ITTs which are using this ABB
- **Technical Implementation**: description of the profile of the standard
- **Implementation details:** eventual implementation details or sample code
- **Done checklist,** as defined in the ABB section.

### L.3.2 Architecture Principles

The overarching principles applied in the design of the architectural components, (ABB, IBB) are based on such concepts as Openness, Reusability, and Technological neutrality and data portability amongst the others defined in the European Interoperability Framework (EIF)[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#5].

The building blocks foster **composability**, e.g., they are designed in the way that they can adapt to the various Datex II deployments. A Cybersecurity architect may use either one of the RATs defined in this document, or either create its own one by selecting the ABBs and deriving the corresponding IBB, either guided or not by the methodology defined in this document.

The design of the building blocks is constrained by the following Design:

- The technology is Development & Deployment where possible. Research and Development is discouraged.
- It shall be based on open standards.
- They shall be production ready and shall not mandate any internal architecture

### L.3.3 The Metamodel

The architectural metamodel is depicted in the Figure below.

[![The architectural metamodel](<https://docs.datex2.eu/exchange-2026/images/image069.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image069.jpg>)

Figure 2 – The architectural metamodel

The metamodel, written using Archimate, can be read as follows[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#6].

*Architectural building blocks provide a set of **requirements,** expressed as functionalities, realizing **security requirements** (expressed as requirement), and access **domain information** (such as traffic regulations, VMS, expressed as domain object). **Building block**s, ABBs (expressed as functionalities) are collections of such requirements to realize the **secure data exchange** service. Security requirements are aggregated from **security best practices** (expressed as requirement)**,** that realize the **protect**ed **data exchange** (expressed as goal). The building block requirement are realized by **solution requirements** (expressed as application functionality) related to **technical specifications** (expressed as constraints), accessing **domain data** (expressed as domain object). The realization of a solution requirement is implemented by single software or hardware **components** (expressed as components).*

This version of the Reference Architecture will define building blocks for the following concepts.

| ABB Name | Description |
| --- | --- |
| Data Integrity ABB | Defines requirements to guarantee data integrity by means of techniques such as Cryptographic hashes, digital signatures |
| Data Encryption ABB | Defines requirements to guarantee the data confidentiality by means of techniques such as Encryption, or Access Control |
| Non-Repudiation ABB | Defines requirements to guarantee various non-repudiation mechanisms (origin, receipt, submission, delivery) for data |
| Audit Trail ABB | Defines requirements to guarantee rules to define what to audit and how |
| Authorization ABB | Defines requirements to guarantee transaction authorization (i.e., authorization aspects for data in transit) |
| Node Authentication ABB | Defines requirements to guarantee the (mutual) authentication of nodes |
| Data Provenance ABB | Defines requirements to guarantee the data provenance (e.g., where the data comes from and it is used) |
| Data Classification ABB | Defines requirements to classify data based on confidentiality, availability, and integrity |
| Consistent Time ABB | Defines the requirements for establishing synchronised time |

| IBB | Description |
| --- | --- |
| Digital Signature IBB | Defines and profiles the technical standards for XML and JSON signatures, establishing trust |
| TLS IBB | Defines the requirements and use of TLS 1.3 with BCP 195 |
| Certificate Pinning IBB | Defines the methodology to pin a certificate, establishing trust |
| Web Service Security IBB | Defines the profile of Web Service Security |
| Audit Syntax IBB | Defines the syntax and the semantics for the audit trails |
| JWT IBB | Defines and profiles the technical standards for transaction authorization based on OAuth 2.0 and JWT |
| Provenance and Data Sharing IBB | Defines the technical standards for the provenance of data |

#### L.3.3.1 Architecture views

In Enterprise Architecture, a viewpoint represents a particular view on a building block whose audience is a specific stakeholder. For example, business architects are more likely to be interested in business processes, while system administrators in the deployment of components, while software developers in code samples. Each building block (either architectural or interoperability) has the following viewpoints.

#### L.3.3.2 Business Process View

In this view there are representations of:

- business event triggers,
- internal and external actors and roles,
- processes that realise business services.

|  |  |
| --- | --- |
| **Stakeholders** | Domain application architects |
| **Concerns** | High level description of the functionality |
| **Layer** | Archimate / Business / Application |
| **Aspects** | Behaviour, active structure, passive structure |

As example, the following archimate diagram shows the view for the process "Encrypt Data".

[![Example Business Process View](<https://docs.datex2.eu/exchange-2026/images/image070.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image070.jpg>)

Figure 4 – Example Business Process View

The figure is described as follows: *when **new data arrives**, it triggers the business process of **data encryption.** Having **Key Pairs** available, the data encryption process is composed of set of activities. Firstly, it **creates a signature structure**, then it **signs the data** arrived, then it is **encrypted**. Every service accesses the object **data to be exchanged.***

#### L.3.3.3 Application View

In this view there are representations of:

- Application landscape,
- Interfaces
- Highlight dependencies.

|  |  |
| --- | --- |
| **Stakeholders** | IT Software architects |
| **Concerns** | Application data exchange |
| **Layer** | Archimate / Application |
| **Aspects** | Behaviour, active structure, passive structure |

The following picture shows an example of Application view for the Data Encryption.

[![Example of Application View](<https://docs.datex2.eu/exchange-2026/images/image071.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image071.jpg>)

Figure 5 – Example of Application View

In the figure below, the business view is enriched with application view components. Each business function is accessing the respective data. For example, the *manage key pairs,* accesses *key pairs*. Similarly, the other business functions access their relative data. In order to create data, interfaces are defined. In particular, the application shall expose three interfaces, the *createSignatureStructure*, *signData,* and *encryptData*[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#7]*.*

#### L.3.3.4 Technology View

In this view there are representations of:

- Nodes representing client and servers,
- Model Hardware Resources
- System for infrastructure level.

|  |  |
| --- | --- |
| **Stakeholders** | IT System Administrators |
| **Concerns** | Technological aspects (such as code, or deployments) |
| **Layer** | Archimate / Technology |
| **Aspects** | Behaviour, active structure, passive structure |

The following picture shows an example of Technology view for the Data Encryption.

[![Example of Technology View](<https://docs.datex2.eu/exchange-2026/images/image072.png>)](<https://docs.datex2.eu/exchange-2026/images/image072.png>)

Figure 6 – Example of Technology View

In the figure above, the business and application views are enriched with technological components. The interfaces are implemented in a system software, *encryption methods,* owned by a node, a *data provider* (e.g., a NAP).

[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#2]: Article cited: Jeanne W. Ross, *Enterprise Architecture, Driving Business Benefits From It*, MIT Center for Information System Research, 2006, available at [https://cisr.mit.edu/publication/MIT\_CISRwp359\_EntArchSlctdRsrchBriefs](<https://cisr.mit.edu/publication/MIT_CISRwp359_EntArchSlctdRsrchBriefs>) (Last Access May 2, 2023)

[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#3]: See, e.g., [https://www.opengroup.org/togaf](<https://www.opengroup.org/togaf>), (Last Access May 2, 2023)

[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#4]: IBBs are similar in concept as TOGAF 9 solution building blocks, but they add interoperability aspects such syntactical and semantical requirements to allow an interoperable data exchange. See, [https://pubs.opengroup.org/architecture/togaf91-doc/arch/chap37.html](<https://pubs.opengroup.org/architecture/togaf91-doc/arch/chap37.html>), last access May 29, 2023

[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#5]: See, e.g., [https://joinup.ec.europa.eu/collection/nifo-national-interoperability-framework-observatory/european-interoperability-framework-detail](<https://joinup.ec.europa.eu/collection/nifo-national-interoperability-framework-observatory/european-interoperability-framework-detail>), last Access May 29, 2023

[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#6]: Typographycally, **bolded** terms relate to concepts, while underlined terms represent the relations, and "(expressed as" means the specific Archimate elements

[^/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/#7]: The meaning of this will be shown in the building block. In few words is to allow the variability points of the building block itself, when data just need to be signed, or just encrypted, or both.
