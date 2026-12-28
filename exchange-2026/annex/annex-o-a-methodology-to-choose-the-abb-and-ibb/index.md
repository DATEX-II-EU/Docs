# Annex O - A methodology to choose the ABB and IBB

This Annex provides a sample methodology, based on interviews, to select the ABBs and IBBs and to create a RAT tailored for the mitigations of context-specific risks pertaining Datex II exchanges. An example of the use of the methodology to the Datex II CIS Collaborative ITS (the Center to Center scenario) will be given.

Each ABB has a field, named *Tag*, which represents the Datex II feature such as *Client Identification, Supplier Identification*. Additional tags are implemented by Audit Trail, Data Classification, Data Encryption, and Data Provenance ABB. The methodology proposed is designed upon a set of questions that should assist the System Architect (i.e., the professional that is in charge to provide security to a Deatex II exchange) to create a list that will match the Tag field of the ABB.

The methodology acts systematically by defining a set of questions defined upon the concepts of ISO 27001:2022, namely Confidentiality, Integrity, and Availability. The triad is then evaluated upon a set of questions that are based on the context and the risk analysis of the stakeholders. Each question is associated with a specific ABB tag (Datex II features) and the questionnaire is aimed at eliciting the tags which will then represent a building block. The tags associated to the building blocks are shown in the following table.

| ABB | Tag Implemented (Datex II Feature) |
| --- | --- |
| Node Authentication ABB | Client Identification |
|  | Supplier Identification |
| Data Integrity ABB | Integrity |
| Data Encryption ABB | Confidentiality In Transit |
| Node Authentication ABB, Authorization ABB | State the intended recipient |
| Node Authentication ABB | Client Authentication |
|  | Supplier Authentication |
| Authorization ABB | Client Authorization |
| Non-Repudiation ABB | Non-Repudiation |
| Audit Trail ABB | Logging (non-Datex II feature) |
| Data Classification ABB | Data Classification (non-Datex II feature) |
| Data Encryption ABB | Confidentiality At Rest (non-Datex II feature) |
| Data Provenance ABB | Provenance (non-Datex II feature) |

The methodology is divided in three stages.

- **Stage 1** (inventory of the requirements of the use case and selection of ABB). At this stage, the system architect will develop a questionnaire that systematically covers the uses case under analysis in terms of CIA
- **Stage 2** (association of the ABB). At this stage the Datex II PIM, and EP+FEP are done. For each transaction in the UML sequence diagram, and for each item in the UML Class diagram, the system architect will map the tags (hence, features) to each item or transaction. At this stage, tags will drive where the ABBs are used, creating the *Reference Architecture Template* for the PIM
- **Stage 3** (selection if IBB). At this stage, the Datex II PSM is defined. The technology defined by the PSM drives the selection of the IBB inferred by the ABB selected in Stage 2. This is the *Interoperability Technological Template* (the Solution Architecture)

In this example, the control centers of two Road Operators agreed to exchange Datex II data over internet. The methodology requires to prepare a list of questions that help to create a shortlist of ABB and IBB to implement, based on the risks to which the context is exposed to.

The use case is as follows. *Two Road Operators, ACME and BALLY, agreed to exchange real time traffic information using Datex II. Such exchanges will be done through Internet.*

The system architect begins the methodology by organising interviews with the relevant stakeholders (legal offices, IT Operations, Risk analysis).

## Stage 1

The objective is to inventory of the requirements of the use case. The system architect defines the questionnaire based on CIA.

Analyse the high-level goals in terms of *confidentiality*.

- Question 1(to legal office and Risk)**:** is the data public or should it be kept confidential and restricted to a group of users? Answer: *Yes, data shared between ACME and BALLY may contain demographics or personal data. Moreover, the information shall be evaluated by the operators of the respective companies before making it public.*Architect tracks the *Client Authorization*
- Question 2(to legal office and Risk): does the context have already some policy or regulations in terms of data classification? Answer: *Yes, both ACME and BALLY have data classification policies in place.* Architect tracks the tag *Data Classification*
- Question 3(to legal office and Risk): could the data in transit be observed passively? Answer: *No. data should be kept confidential.* Architect tracks the tag *Confidentiality in Transit*.

Analyse the high-level goals in terms of *integrity.*

- Question 4 (to Risk): what could happen if the data is manipulated in its way? Answer: *The data will not be valid anymore, and this could cause a traffic jam or even crashes*. Architect tracks the tag *Integrity*
- Question 5 (to Risk): should logs be available to understand who accessed the data? Answer: *as the data is only considered in transit, there is no need to log data access.* Architect do not track any tag.
- Question 6 (to Risk): is there a failure if a message sent is not coming from/going to the intended actor? *Yes, a malicious sender can introduce a congestion, traffic jam, or even car crash.* System Architect tracks non-repudiation

Analyse the high-level goals in terms of *availability.*

- Question 7 (to Risk and Legal): is there an impact if the system gets compromised and therefore no service is delivered? Answer: *yes, if the system gets compromised and the service is not available, compensating measures should be in place.*

The questionnaire questions have been built with the following relationships with the ABB tags/Datex II Features. The corresponding ABB is indicated in brackets.

| Question | Tag Implemented (Datex II Feature) |
| --- | --- |
| Question 1 | Client Authorization (Authorization ABB) |
| Question 2 | Data Classification (Data Classification ABB) |
| Question 3 | Confidentiality in Transit (Data Encryption ABB) |
| Question 4 | Integrity (Data Integrity ABB) |
| Question 5 | Logging (Audit Trail ABB) |
| Question 6 | Non-Repudiation (Non-Repudiation ABB) |
| Question 7 | Availability (n/a) |

The application of the methodology elicited the use of 5 ABB with an indication on availability, which is not covered by any ABB as it is deployment dependent. This ends Stage 1.

## Stage 2

At this stage, the PIM is created, and shown in Figures

[![](<https://docs.datex2.eu/exchange-2026/images/image115.png>)](<https://docs.datex2.eu/exchange-2026/images/image115.png>)

## Bibliography

|  |
| --- |
| [ISO/IEC 19501:2005](<https://www.iso.org/obp/ui#iso:std:iso-iec:19501:ed-1:en>), *Information technology — Open Distributed Processing — Unified Modeling Language (UML) Version 1.4.2* |
| ISO/IEC 19505-2:2012, Information technology — Object Management Group Unified Modeling Language (OMG UML) — Part 2: Superstructure |
| [ISO 24531:2013](<https://www.iso.org/obp/ui#iso:std:iso:24531:ed-2:en>), *Intelligent transport systems — System architecture, taxonomy and terminology — Using XML in ITS standards, data registries and data dictionaries* |
| W3C Recommendation, Extensible Mark-up Language (XML) 1.0 (Fifth Edition), 26 November 2008 |
| W3C Recommendation, Namespaces in XML 1.0 (Second Edition), 16 August 2006 |
| SAE J2354 — *Message Sets for Advanced Traveler Information System (ATIS), Revision 2.0, January 2004* |
| ISO 3166‑1, Codes for the representation of names of countries and their subdivisions — Part 1: Country codes |
| ISO/IEC 10646, Information technology — Universal Coded Character Set (UCS)<br>ISO 14827-3, Transport information and control systems — Data interfaces between centres for transport information and control systems — Part 3: Data interfaces between centres for intelligent transport sytems (ITS) using XML (Profile A)<br>ISO/IEC 19505‑1, Information technology — Object Management Group Unified Modeling Language (OMG UML) — Part 1: Infrastructure<br>ISO 21217, Intelligent transport systems — Communications access for land mobiles (CALM) — Architecture<br>CEN/EN 16157 (all parts), Intelligent transport systems — DATEX II data exchange specifications for traffic management and information — CEN (some parts as TS - 2011 to 2020)<br>EN 15531 (all parts), Public transport — Service interface for real-time information relating to public transport operations — CEN (2015)<br>XEP-0060: Publish-Subscribe - XMPP Standards Foundation (© 1999 - 2016)<br>RFC 6120: Extensible Messaging and Presence Protocol (XMPP): Core — IETF (March 2011)<br>W3C Publish-Subscribe Notification for Web Services 1 - Version 1.0 - 03/05/2004<br>Web Services Base Notification (WSN) - Version 1.3 - OASIS - 1<sup>st</sup> October 2006 |

\[1\] ISO 3166‑1, Codes for the representation of names of countries and their subdivisions — Part 1: Country codes

\[2\] ISO/IEC 10646, Information technology — Universal Coded Character Set (UCS)

\[3\] ISO 14827-3, Transport information and control systems — Data interfaces between centres for transport information and control systems — Part 3: Data interfaces between centres for intelligent transport sytems (ITS) using XML (Profile A)

\[4\] ISO/IEC 19505‑1, Information technology — Object Management Group Unified Modeling Language (OMG UML) — Part 1: Infrastructure

\[5\] ISO 21217, Intelligent transport systems — Communications access for land mobiles (CALM) — Architecture

\[6\] CEN/EN 16157 (all parts), Intelligent transport systems — DATEX II data exchange specifications for traffic management and information — CEN (some parts as TS - 2011 to 2020)

\[7\] EN 15531 (all parts), Public transport — Service interface for real-time information relating to public transport operations — CEN (2015)

\[8\] XEP-0060: Publish-Subscribe - XMPP Standards Foundation (© 1999 - 2016)

\[9\] RFC 6120: Extensible Messaging and Presence Protocol (XMPP): Core — IETF (March 2011)

\[10\] W3C Publish-Subscribe Notification for Web Services 1 - Version 1.0 - 03/05/2004

\[11\] Web Services Base Notification (WSN) - Version 1.3 - OASIS - 1<sup>st</sup> October 2006

\[12\] ISO/IEC 19505-2:2012 Information technology — Object Management Group Unified Modeling Language (OMG UML) — Part 2: Superstructurex

---

---

i checked over the 2020 WSDL and it doesn't appear.

we updated the ISO PIM doc and resolved the comment there

if we want to update such this is not a mistake or an error but a conservative decision made in Exchange 2020 to keep the previous WSDL URI. so in case we want to change we need a decision as the WSDL would change for 2026

Confidentiality is considered as a whole as it can consist in Confidentiality In Transit or At Rest but Exchange will deal mostly with In Transit, ( definition updated) . BTW the confidentiality is quoted as overall Confidentiality

we will update the overall PIM+PSM document asap
