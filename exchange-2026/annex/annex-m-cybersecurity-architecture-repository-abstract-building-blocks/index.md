# Annex M (informative) Cybersecurity Architecture Repository, Abstract Building Blocks

## M.1 Introduction

The present Annex introduces all possible features, namely ABB, related to security which satisfy security requirements and can be implemented by specific IBB described in Annex N.

For a specific definition of the conventions used in this Annex to describe an ABB please refer to Annex L

## M.2 Node Authentication ABB

### Rationale

Establishing a secure network communication channel is foundational of any data exchange. To be considered secure, a *communication channel* between two services shall enjoy such properties as

- Confidentiality - through TCP packet encryption
- Authentication - through cryptographic means among the services
- Authorization - through the validation of specific access credentials

This ABB provides such **basic security** properties needed by all form of secure systems.

When performing data exchange, applications establish a communication channel using a protocol over a network socket. By design, any user in the network can observe, modify, and forge packet in transit, even more a malicious user. Those are named *passive* and *active* attacks, respectively. A malicious user can impersonate either a sending or a receiving application, effectively hindering the data confidentiality, availability, and integrity of the data being exchange. Without establishing a secure communication channel as defined by this ABB, there are no other means to guarantee the authenticity of the sender, nor that the receiver has a data sharing agreement in place.

Notably, this ABB works at *node* level. A node is an application that, in an end-to-end fashion, needs to exchange data with another application.

Nodes are divided in two types:

- **Secure Node**: is a system that provides security and privacy services (user authentication, secure communications, security audit reporting, and security policy enforcement) for *all the software and services running in the system*. A secure node is a system where not only the application is sharing data using secure communication channels, but also the operating system is controlled by the node itself for which, for any access to data, this is protected and audited adequately. Notably, a secure node vendor does not need to invent its own disk drives or write its own operating system. Contractual control over security is considered to be sufficient. If exceptions to the concept of secure node on the system are known, a short list of exceptions may be provided. It is up to a risk analysis to indicate that those exceptions are not significant, and the full list of exceptions is documented. This permits cloud-based and other system architectures to claim to be a secure node when there are sufficient contractual controls to ensure that security and privacy services cover the entire relevant hardware and software stack. An example of a secure node is a sensor or an actuator. Also, a server whose only mean to access is through a Privilege Access Manager (PAM) which records all the sessions, eventually blocks commands, and audits all the access to the data, is considered a secure node.
- **Secure Application**: is a system that shares data exclusively with a secure communication channel, but it does not own its entire stack. An example of secure application is a server, either local or in the cloud, where there is no audited access to the data or to the services. Or a mobile app, sharing resources within a mobile phone.

The definitions of secure node or secure application should be used to guide the risk analysis and the cybersecurity tests. For instance, a secure node can maintain a secret (similarly to the concept of *confidential client,* see AUTHZABB) while a secure application should rely on other external services (e.g., a Hardware Security Module).

It is worth noting that to establish a secure node or application, a Public Key Authority is usually contacted and used. Thus, this ABB assumes that the entire governance model of the Certification Authority includes Cybersecurity by design. In fact, it is assumed that the organization shall maintain procedures, policies, services, and IT administration staff trained to maintain the authentication mechanism based on a PKI secured. In particular, the PKI should maintain adequate records and backups of authentication information, maintain a local and online certificate revocation list in order to remove untrusted certificates. Moreover, the organization should have procedures to replace keys and certificates that have been lost or compromised in a timely fashion. The highest impact when dealing with secure nodes is usually the number of certificates installed remotely. Secure nodes such as sensors are relatively complex to access and to change, thus an automated solution is strongly recommended, using standards such as ACME (rfc 8555), CMP (rfc4210), SCEP (rfc 8894), EST (rfc 7030). A suggested time for certificates is between 60 days and 1 year, depending on the automation efficiency. Note: shorter the certificate validation is, less relying on certificate revocation.

[![NODEABB model](<https://docs.datex2.eu/exchange-2026/images/image073.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image073.jpg>)

Figure 8 - NODEABB model

The archimate model for the ABB is defined in the Figure above. The motivation for this ABB is to *Protect Data in Transit*, which is realised by the *Secure Data Exchange,* in turn realised by establishing a business process on *certificate provisioning* which accesses both *client* and *server* certificates. Those are also accessed by *client* and *server* applications (either secure node or secure applications) to communicate through a *communication network* for *data sharing*.

### Tag

Client Authentication, Supplier Authentication, Client Identification, Supplier Identification, Confidentiality in Transit

### Generic Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| NODEABB-1-T | Either the Secure Node or the Secure Application SHALL share data only through a Secure Communication Channel for all network connections |  |
| NODEABB-2-T | Provide sufficient authentication methods, based on risk assessment, to ensure that only authorized users have access to the system | Use of a Secure Remote Access - Use of Certificate Pinning - Use Multifactor Authentication |

### Views

#### Business Process View

The Business Process View is composed of two business processes: a secure data exchange service and a certificate provisioning function. This means that when deploying this ABB, the security architect SHALL define at least two processes.

- Certificate provisioning: in this case, a PKI is contacted or established, with criteria based on the IT security policy of the company. Usually, a commercial CA is contacted. In case where machine-to-machine authentication is needed (e.g., in NODEABB-2-T), an internal CA may be provided

  [![](<https://docs.datex2.eu/exchange-2026/images/image074.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image074.jpg>)
- Secure data exchange: in this case, a procedure or a policy is shared with the stakeholders interested in the data exchange. For example, it is shared the entire certificate chain, or the certificate practice statement (or at least its public part), among the stakeholders. A potential “trust list” may be created, where all root and sub-CA of all the stakeholders are shared through a central point of contact. Potentially, the single certificate may be exchanged out of band in case of certificate pinning.

#### Application View

The Application View is composed of two Certificates / Key Pairs which shall be made public / protected. In this case, for such components which can be considered critic, these data objects may be stored in a Hardware Security Module .

[![](<https://docs.datex2.eu/exchange-2026/images/image075.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image075.jpg>)

#### Technology View

The technology view is composed of two applications, a server (e.g., a Tomcat server running on a Linux host) or a client (e.g., a Java or a Python application) requesting data through an TCP/IP communication network (e.g., a corporate LAN or even internet). Notably, both the client and the server can be secure node or application. In fact, it is suggested to protect the physical and logical access to the machines through the use of a Secure Remote Access (Privilege Access Manager) solution, in order to audit, log, and protect the information from the unwanted sysadmin.

[![](<https://docs.datex2.eu/exchange-2026/images/image076.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image076.jpg>)

### Related ABB

\[Consistent Time ABB\] to provide synchronized clocks, needed by all cryptographic algorithms.

\[Audit Trail ABB\] to provide interoperability and secure reporting of all the security-relevant activities

\[Authorization ABB\] To define authorisation means over an authenticated channel.

### Done Checklist

The building block is successfully implemented if

1. all network communications sharing data are mapped and secured using the requirements defined
2. a risk analysis is performed evaluating the variability points identified, thus evaluating which IBB to use (certificate pinning, authorization, audit trail).

### IBB Realization

\[Certificate Pinning IBB\] to provide means to enforce out-of-band authentication of remote certificates exchanged during the establishment of a secure channel

\[TLS IBB\] The implementation of TLS, used to establish a secure channel

\[Web Service Security IBB\] For using WS-Security instead of TLS

## M.3 Authorization ABB

### Rationale

This profile enables network authorization when using RESTFul transactions.

Being authorized means that the user, or the machine (also known as “the principal”) has legitimate access to the resource. The authorization includes identifying the user and the application that is making the request to the HTTP RESTful server, so that server can make further access control decisions. Example of applications are when a user accesses a web application, or when a RESTFul client is accessing a resource through a set of APIs, or via a mobile phone.

This ABB makes use of OAuth 2.0 \[rfc6749\] as authorization protocol. Other mechanisms (e.g. HTTP basic authentication) SHALL NOT be used. Notably Github, Facebook, and Google APIs use it. OAuth relies on authentication scenarios called *flows*, and this ABB constraints the use of three specific flows, named “Authorization code”, “client credentials”, and “Proof Key for Code Exchange” (PKCE), according to the current best practice \[draft-ietf-oauth-security-topics-21, exp 31 March 2023\].

The exchange is as follows.

[![](<https://docs.datex2.eu/exchange-2026/images/image077.png>)](<https://docs.datex2.eu/exchange-2026/images/image077.png>)

A resource client (the application) interacts with the Authorization Server to get an access token. The application then uses the access token to access to the resource on the Server. In turn, the server is able to make reliable and accurate authorization decisions, and it is expecting a common method for receiving access tokens. Clients and application developers expect a common method for obtaining and using access tokens.

OAuth 2.0 clients are defined in two types: *public* and *confidential* (see, as a reference the Node Authentication ABB). A public client is a client who is not capable to hold a secret (e.g., a key material), and it is typically a web browser, or a Smartphone app. A *confidential* client is capable to hold a secret instead. When architecting the system, this definition will guide the authorization flow to use.

OAuth 2.0 is agnostic to the type of tokens to be exchanged. A token is typically included in a wrapper that can be either *access*, *id*, or *refresh*, used to accessing a resource, identifying a principal, or used to obtain additional tokens when they expire, respectively. Implementations use Opaque tokens (e.g., crypto material who are proprietary by the server). This ABB SHOULD use Json web Tokens (JWT), as defined in JWTBB.

Authorization flows identified by this BB are the following:

- Authorization code grant \[rfc6749, Sec 4.1\]: it is used to obtain both access and refresh tokens and it is optimized for confidential clients. It is based on HTTP redirect, and it may require user to enter username and password in a form. The implementation requirements are defined in section 4.1.1 of rfc6749. The definition of Scope will be further defined by additional BBs
- Client credential grant \[rfc6749, Sec 4.4\]: The client can request an access token using only credentials, when the client is requesting access to the protected resources under its control, or those of another resource owner that have been previously arranged with the authorization server. This is optimized for confidential clients. The implementation is defined in Sec 4.4.1 and subsequent.
- PKCE \[rfc7636\]: this flow is optimized for public clients whose risk of authorization code interception attack is relevant.
- Native Apps \[rfc8252\]: this flow is optimized for authorization requests initiated by native apps (e.g., swift, kotlin, java), or made through external user-agents.

The OAuth 2.0 authorization framework requires client identification, which may be based on a *client\_id* parameter. Depending on the flow, the use of the client\_id may be required. For example, the Authorization code grant type requires the use of client\_id for client identification, while the client credential grant does not.

The framework also requires client authentication for confidential and credential clients. It recommends the use of asymmetric methods for client authentication \[Oauth 2.1, Sec 9.1\], as specified in the Node Authentication ABB.

When defining and choosing the authorization flow, the OAuth 2.0 Threat Model \[rfc6819\] SHALL be considered.

[![AUTHZABB Archimate Model](<https://docs.datex2.eu/exchange-2026/images/image078.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image078.jpg>)

Figure 9 - AUTHZABB Archimate Model

The figure above shows the archimate model of the Authorization ABB. In order to provide **authorized access to data,** three business processes shall be in place: parties have **to agree on the authorization flow to use, establish trust**, and **authorize transaction**. Those processes are realized by three applications: the **resource client** which can be either public or confidential, the **resource server,** which guarantees the access control based on the claims contained in the **authentication token** provided along with the transaction, and the **authorization server.** The resource client and servers are implemented by the **client** and **server**, respectively. Notably, the authorization server may be outsourced (see the Technology View).

Differently from the Node Authentication ABB, who can provide *basic* authorization capabilities by e.g., denying data access to untrusted nodes, this ABB works at a higher level, as the authorization is given to the specific human or service (the **principal**) owning the resource client.

### Tag

Client Authorization, Supplier Authorization

### Generic Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| AUTHZABB-1-T | The Resource Client SHALL choose an authorization flow based on the type of client and the threat model |  |
| AUTHZABB-2-T | The Resource Client SHALL obtain and incorporate token in a RESTFul transaction using the Authorization: Header over a TLS protected channel as provisioned in the Node Authentication ABB | Use of mutual authenticated TLS channel should be governed by a risk analysis |
| AUTHZABB-3-T | The Resource Server SHALL obtain the token from the transaction, and verify its integrity |  |
| AUTHZABB-4-T | The Resource Server SHALL perform a token introspection |  |

### Views

#### Business Process View

The Business Process View is composed of several business elements.

- Stakeholders shall agree on the authorization flow to be used. Further guidance can be found in the rfc and in the rationale. Usually the choice depends upon the type of client, either confidential or protected, and if the data exchange is machine-to-machine, or principal-to-principal.
- Stakeholders shall establish trust. The way how it is done, is out of scope of this document. Trust establishment is made usually by means of contractual agreement underlying technical requirements (such as the implementation of the architecture defined in this deliverable), ISO 27001 certifications.

  [![](<https://docs.datex2.eu/exchange-2026/images/image079.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image079.jpg>)
- Stakeholder shall agree on authorize the transaction. There shall be a list of agreed attributes to be exchanged defined as a list of syntactic and semantic values.
- Principals should be provisioned, and their identity should be part of the trust establishment.

#### Application View

The Application View is composed of the two components, the client and the server. At deployment level, particular care shall be made to the client in case it is a confidential one (e.g., using a Hardware Security Module, HSM to handle keys, or having a tool which is rotating certificates, as suggested in the NODEABB). Similarly, a Resource Server should be adequately protected, e.g., in an ISO 27001 audited data center where procedures for both logical and physical protection are in place.

[![](<https://docs.datex2.eu/exchange-2026/images/image080.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image080.jpg>)

The authorization server is the owner of the identities. This application component may be either internal or external to the data exchange.

#### Technology View

Technologically, this ABB is composed of two applications, the client and the server. Notably, the authorization server is deliberately left out of scope, as it may be external to the data exchange.

[![](<https://docs.datex2.eu/exchange-2026/images/image081.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image081.jpg>)

Both client and servers may be Linux or Windows-based services, exposing the applications.

### Related ABB

\[Consistent Time ABB\] to provide synchronized clocks, needed by all cryptographic algorithms.

\[Audit Trail ABB\] to provide interoperability and secure reporting of all the security-relevant activities.

\[Node Authentication ABB\] to provide a secure channel when contacting the authorization or the resource server. Notably that non-TLS connections to the server and to the authorization server MUST NOT be used. The mutual version should be evaluated by a risk analysis as suggested by the Node Authentication ABB.

### Done Checklist

The building block is successfully implemented if

- It has agreed a mechanism to exchange tokens
- It has agreed a set of attributes to evaluate the authorization decision upon
- It has been evaluated the classification of the client (public/confidential)
- An authorization server is available, capable to handle client\_ids

### IBB Realization

\[Certificate Pinning IBB\] to provide means to enforce out-of-band authentication of remote certificates exchanged during the establishment of a secure channel

\[TLS IBB\] The implementation of TLS, used to establish a secure channel

\[Authorization IBB\] provides a minimum set of attributes for a token to be used to authorize, based on JWT

## M.4 Data Integrity ABB

Name: Data Integrity ABB - DIABB

### Rationale

Data Integrity is defined by the NIST Glossary as *guarding against improper information modification or destruction and includes ensuring information non-repudiation and authenticity*.[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#8] Data integrity is foundational to ensure data quality, and trust establishment. It is usually performed by means of One-Way Hash Functions, such as SHA, and in untrusted channels where cryptographic operations are possible (e.g., in IT) with digital signatures. When PKI is used (see NODEABB), integrity protection is also providing data authentication, ensuring a minimum way to provide weak non-repudiation (see NONREPABB). Data integrity is provided both,

- at rest where integrity check may be performed out-of-band or far away in time, or,
- in transit, when data is shared between stakeholders.

Cybersecurity techniques to protect those two different states exists and they cover also long-term signature validation. However, in this ABB the following techniques will be used for both data at rest and in transit:

- ADeS, Advanced Electronic Signatures, including long-term variants
- Hash functions and Canonicalization algorithms

The reason is due to the fact that data is shared and stored in high level concepts, and thus the need to use ad-Hoc HMACs is not foreseen.

The EU regulation 910/2014, the “eIDAS”, sets the regulatory framework for digital signatures, one of the countermeasures to guarantee data integrity. The eIDAS technical specifications[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#9] make use of \*ADeS as a way to implement the information, as well as containers to hold file objects and their associated signatures (the ASiC).

When using long-term signatures, it is advisable to start taking into account the Post-Quantum Computing aspects. In fact, architects shall consider eventual re-signature of data (at rest) algorithms such as Dilithium or other NIST-approved standards. Risk Analysis and bandwidth considerations should guide the evaluations.

Digital signature can be either Detached, Enveloping, Enveloped….

[![](<https://docs.datex2.eu/exchange-2026/images/image082.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image082.jpg>)

Figure 10 - Archimate model for Data Integrity

The data signature is provided by two main business processes:

- Maintain Data Integrity, mandatory, which is devoted to providing integrity, by means of signature,
- Verify Data Integrity, optional, which is devoted to verifying the integrity in due time

### Tag

Data Integrity

### Generic Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| DIABB-1-T | Data Integrity SHOULD be provided by means of Digital Signatures | Hash functions MAY be used by sensors in trusted (e.g., air gapped) networks |
| DIABB-2-T | Obsolete Hash Functions SHALL NOT be used |  |
| DIABB-3-T | Authentication of the data SHOULD be perfomed when receiving, by means of PKI verification | Risk analysis may be performed to avoid certificate verification |
| DIABB-4-T | Asymmetric digital signature mechanisms SHOULD be used | Integrity verification by symmetric means MAY be implemented only when a key distribution channel is available |
| DIABB-5-T | Long-term signatures MAY be used | When the integrity and authentication verification go beyond the validity of the CA, ADeS SHALL be used. |
| DIABB-6-T | Containers SHOULD be used when dealing with multiple data objects | If multiple data objects are exchanged, the use of containers should be considered. |

### Views

#### Business Process View

The business process view is composed of two processes (maintain data integrity and verify data integrity).

- The *maintain data integrity* process is established upon data to be exchanged[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#10]. Firstly, the process creates a metadata structure, the “signature structure” that contains meta information about how the signature is done. In fact, signature algorithms, canonical form of data, hashing functions shall be defined prior to the implementation of the process. After the creation of the metadata, the signature value is computed: data is canonicalized, hashed, and then signed, creating *Signed Data*.
- The output of signed data is then verified with the *Verify Data Integrity* process. Also, this process is composed of two sub-functions: verify the signature and authenticate the certificate used to sign (to provide integrity and authentication properties).

In order to implement the system, trust shall be established (see Views section of Authorization ABB). Once trust is established, a set of key pairs (in form of X.509 certificates) are shared amongst the two processes. Thus, a **certificate policy** on certificate **and trust management** should be put in place, which covers issuing and online revocation of certificates (see, e.g., TLS IBB).

[![](<https://docs.datex2.eu/exchange-2026/images/image083.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image083.jpg>)

#### Application View

The application view is composed of four data objects and one interface, as follows.

- Data to Be Signed, a data structure holding the data in its canonical form, ready to be signed. It is of utmost importance that this data is protected by the application, by, e.g., not storing for long time in the hard disk, or to be handled in memory just for the signing instant.
- Key Pairs, a data structure holding the signing keys. Application should secure the keys by storing them in safe place (e.g., HSM, Secure Element, or with access control mechanism, in a file system), and with less exposure in memory as possible (e.g., by zeroing the data structure when used, and not to be stored in immutable objects)
- Signature Structure, a data structure which contains the metadata about the signature itself. This information is public, but the specific structure must be defined upfront (e.g., as in the XMLSDG IBB).
- Signed Data, a data structure which contains both the signed data and its metadata. The information is publicly available; however the syntax of the structure shall be defined upfront (e.g., JSON, XML, aDES).

[![](<https://docs.datex2.eu/exchange-2026/images/image084.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image084.jpg>)

#### Technology View

The technology view is implemented by a several methods, which should be hardened or, at least, reviewed using a SAST approach. The XMLDSG IBB provides a sample implementation.

[![](<https://docs.datex2.eu/exchange-2026/images/image085.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image085.jpg>)

### Related ABB

\[Consistent Time ABB\] to provide synchronized clocks, needed by all cryptographic algorithms.

\[Audit Trail ABB\] to provide interoperability and secure reporting of all the security-relevant activities.

\[Non-Repudiation ABB\] to provide different non-repudiation scheme

### IBB realization

\[Digital Signature IBB\] Defining XML, ADeS (XAdES, CAdES, PAdES), signatures

### Done Checklist

The building block is successfully implemented if

- It has been agreed a format for data signature
- It has been defined a policy to trust cryptographic material

## M.5 Data Provenance ABB

Name: Data Provenance ABB - DPABB

### Rationale

Provenance is the foundation of data quality. In a decentralized or distributed setting where multiple sources share data with several endpoints, creating a chain of trust and quality among the stakeholder is crucial. Provenance has two different viewpoints: from the *source*, it answers the question “where the data goes”, while from the *destination*, answers the question “where the data comes from”. Moreover, Data Provenance tracks also all the permutations of data over its lifecycle. The objective of Data Provenance is similar to Non-Repudiation ABB: it collects evidence about a data exchange, in a interoperable way. However, Non-Repudiation ABB is not efficient when in a distributed scenario, as the non-repudiation tokens may grow exponentially (two - or more token per single point-to-point exchange) while Data Provenance is designed to hold the information in a single, central, document.

According with W3C[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#11], provenance is defined as information about entities, activities, and people involved in producing data, which can be used to form assessments about its quality, reliability and trustworthiness.

Intuitively, Provenance is defined as follows.

[![The W3C Definition of PROV](<https://docs.datex2.eu/exchange-2026/images/image086.png>)](<https://docs.datex2.eu/exchange-2026/images/image086.png>)

Figure 11 - The W3C Definition of PROV

*Entities* are data that can be derived by other entities as well. For instance, an XML representing traffic conditions may be defined upon information about a previous condition. This is expressed by using the *wasDerivedFrom* action. *Entities* are generated by *Activities* (e.g., publications, transfer, creation, modification) via the *wasGeneratedBy*. Activities may use other entities to be performed. Both Entities and Activities are attributed to and associated with *Agents*, respectively. Agents are either humans (in the form of accounts) or generic principals, such as Software components (e.g., the NAP).

Such concepts are applied to every phase of the data lifecycle in a document, the *Provenance Document* which is detached from data. The Provenance Document can be either in XML or in Turtle representation. The set of all provenance documents constitutes the *provenance ontology.*

Subscribers to this ABB, should stipulate a data permutation process to the central provenance service, by sending standardized notifications to update the provenance knowledge base about the specific data item.

Provenance tracking has been implemented using two major patterns: using a *proxy* that intercepts messages and extrapolate provenance data to create and update provenance records, and *client-server*, where a client sends, voluntarily, provenance updates.

[![DPABB Archimate Model](<https://docs.datex2.eu/exchange-2026/images/image087.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image087.jpg>)

Figure 12 - DPABB Archimate Model

The figure above shows the archimate model of the Data Provenance ABB. In order to fulfil the business process to **record provenance**, the two actors, **data provider** and **data consumer** shall be in place. They shall agree on the content of the **Provenance Document** meaning providing a vocabulary for the entities, for the actors, and the agents that will concur with the relevant transactions to record provenance. Data Provider and Consumer are realized by two generic components, one or more **Data Source(s)** and **Destination(s)**. Notably, source and destination can be recursively interchanged. The Provenance Document is realised in this specification in **XML Provenance**. This document is updated and made available by a **Provenance Service**. In fact, every time there is a need to track provenance, the source updates the service with the relevant information. Viceversa, every time there is a need to validate the provenance, the Provenance Service is contacted to retrieve the XML provenance document.

A crucial role is the definition of the provenance **template**: the set of agents, events, and actions, that are a case for a provenance record to be updated, and the relevant transactions. Moreover, it is compelling to define *what to record*: the data exchange, the data manipulation, the data creation, etc. The data for which provenance is requested could span from a single XML up to a dataset. Each data shall be uniquely identifiable, to attain its provenance tracking.

This specification will provide a IBB describing a template for the Datex II data exchange

### Tag

Data Provenance

### Generic Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| DPABB-1-T | All data sources and destination SHALL agree on one or more provenance templates |  |
| DPABB-2-T | The Data Source SHALL update the Provenance Service whenever a relevant data modification, or exchange, happens |  |
| DPABB-3-T | Data SHALL be uniquely identifiable |  |

### Views

#### Business Process View

The business process view is composed by two actors, the data provider and the data consumer, who share a provenance document, while sharing data. In particular, we have

- Stakeholders shall agree on one or more provenance template, i.e., the format of the Provenance Document. Stakeholders need to document what is the process of Recording Provenance (making data identifiable, what re the manipulation that should be recorded, where to update the information, and when the information can be retrieved)
- The Provenance Document shall be trusted, thus agreements between the stakeholders and the authority holding the provenance document shall be in place.

[![](<https://docs.datex2.eu/exchange-2026/images/image088.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image088.jpg>)

#### Application View

The application view is composed by the two components, the data source and the destination. They share a provenance template in a form of XML Provenance shared by the Provenance Service. The connection between the application components and the provenance service shall be performed using NODEABB. The provenance service shall expose an URL which will be accessible by all the components, unauthenticated.

[![](<https://docs.datex2.eu/exchange-2026/images/image089.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image089.jpg>)

### Related ABB

\[Consistent Time ABB\] To provide synchronized clocks, needed by all the algorithms.

\[Node Authentication ABB\] to provide a secure channel when contacting the provenance service.

\[Data Integrity ABB\] to provide a signature over the data to be exchanged and the provenance document itself.

### Done Checklist

The building block is successfully implemented if:

- It has been agreed a provenance template
- It has been agreed which are the data manipulation/transfer activities to record
- It has been established a trust with the central Provenance Service

### IBB Realization

\[Provenance Data Sharing IBB\] The provenance template for the data sharing

## M.6 Data Encryption ABB

Name: Data Encryption ABB - DEABB

### Rationale

Data Encryption is a mechanism to provide confidentiality, e.g., granting access to data only to authorized principals who owns a key. This ABB supports confidentiality by providing a means to encrypt any kind of data in a transport independent way. Its approach enables access to data to be targeted to specific recipients, realising end-to-end encryption, i.e., not allowing intermediaries to access the entire data set, or parts of it (in case of XML-based payloads).

This ABB allows for multiple methods of identity and key management, including X.509 certificates, symmetric keys, or passwords.

To realise these objectives, the ABB makes use of standard technologies such as

- Cryptographic Message Syntax (CMS, rfc 5652)
- XML encryption (XMLENC)
- JSON Web Encryption (JWE, rfc 7516)

Encryption can be potentially grouped with digital signature (as suggested and provisioned by the DIABB). The order when performing signature and encryption is important:

- Sign-before-encrypt: in this way, end to end confidentiality is guaranteed, over authenticated data enjoying integrity
- Encrypt-before-sign: in this way, the data consumer can authenticate the principal who performed the encryption, but not the data itself
- Sign-Encrypt-Sign: in this way, the data consumer can verify both cases

This building block do not prescribe any encryption and signature scenario, as the decision is performed on a use-case-basis.

[![Archimate model for the DEABB](<https://docs.datex2.eu/exchange-2026/images/image090.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image090.jpg>)

Figure 13 - Archimate model for the DEABB

The ABB is shown in the figure above. The data encryption process is performed everytime *new data arrives*, on the object *data to be exchanged,* realized as application component with the same name. A process to manage the keys exists, which are used both for eventual sign (as *create signature structure* and *sign data*), and the mandatory *encrypt data*. For each business function, a data object and its corresponding interface is extracted. The reason why they are specified is due to the fact that signature is optional, and it is part of *Encryption Methods.*

### Tag

Data Confidentiality

### Generic Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| DEABB-1-T | Deprecated encryption algorithms MUST NOT be used |  |
| DEABB-2-T | An encryption and signature scenario SHOULD be agreed ex-ante | Depending on what has to be authenticated, either the data, the encryption, or both |
| DEABB-3-T | A method to securely exchange keys SHALL be in place |  |

### Views

#### Business Process View

The business process view is composed of a main process, who encrypts data, when a new data arrives (the triggering event). The function Manage Key Pairs is essentially a definition of a method to have the key material to prepare the Data To Be Exchanged. In particular, we have the following.

- Manage Key Pairs: is a business function that handles the key material for the (eventual) signature and encryption. Symmetric keys, or private keys are examples of such information. In case of encryption, usually the used key is public. However, when providing signature services, the key material shall be protected and documented similarly as defined in DIABB.
- New Data Arrives: this is a business event that triggers the main process.
- Data To Be Exchanged: this is a business object representing the entire data that is to be exchanged, encrypted and (eventually) signed.
- Within the Data Encryption business process three sub-process exists:

  - Create Signature Structure, as defined in DIABB
  - Sign Data, as defined in DIABB
  - Encrypt Data, it is the process of applying the chosen encryption algorithm with the given key material. In order to perform the encryption/decryption process successfully, the algorithms shall be agreed upfront.

[![](<https://docs.datex2.eu/exchange-2026/images/image091.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image091.jpg>)

#### Application View

The application view is composed of four data objects KeyPair, SignatureStructure, Signed Data, and Encryped Data. The first three objects are similar to the respective defined in DIABB. Similarly, the interfaces createSignatureStructure and signData are defined in DIABB. In particular, the data object Encrypted Data and its related interface encryptData, are the application who apply the encryption algorithm. Particular care shall be taken when implementing the algorithm, e.g., proprietary, non-standard algorithms shall be avoided, and available encryption protocols should be obtained from EUCRYPTO or the NIST references[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#12].

[![](<https://docs.datex2.eu/exchange-2026/images/image092.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image092.jpg>)

#### Technology View

The technology view is composed of two elements: the Data Provider and the Encryption methods. No particular requirements are defined for those components.

[![](<https://docs.datex2.eu/exchange-2026/images/image072.png>)](<https://docs.datex2.eu/exchange-2026/images/image072.png>)

### Related ABB

\[Consistent Time ABB\] to provide synchronized clocks, needed by all cryptographic algorithms.

\[Data Integrity ABB\] to provide information about the signature structure

### IBB realization

N/A.

### Done Checklist

This building block is implemented when:

- A encryption algorithm and its metadata has been agreed
- A syntax for the container of the encrypted data has been agreed
- A policy for the management of encryption and signing keys has been defined by both parties

## M.7 Non-Repudiation ABB

Name: Non-Repudiation ABB - NRABB

### Rationale

Non-repudiation services are mandated to generate, collect, maintain, make available and validate evidence concerning a claimed event or action in order to resolve disputes about the occurrence or non-occurrence of the event or action. Non-repudiation mechanisms provide protocols for the exchange of non-repudiation tokens specific for non-repudiation service. Non-repudiation tokens shall be stored as non-repudiation information that may be used subsequently in case of disputes by services named Trusted Third Parties (TTP).

The following level exists, when dealing with non-repudiation.

- Application logging: unreliable data sent over unreliable message exchange (e.g., developer debug information or info over UDP syslog - there is no interoperability)
- Audit Trail: reliable data sent over unreliable message exchange (e.g., standardized log messages sent over UDP syslog)
- Non-Repudiation: reliable data over realiable message exchange (e.g., standardized log messages sent over reliable protocol such as JMS)

Non-repudiation is often associated to the exchange of documents, in which case the relevant properties are: Definition from the book: *Secure Multiparty Non Repudiation Protocols and Applications*, J. Onieva, J. Lopez, J. Zhou, Advances in Information Security, Springer, 2008

- Non-Repudiation of Origin (NRO)
- Non-Repudiation of Submission (NRS)
- Non-Repudiation of Delivery (NRD)
- Non-Repudiation of Receipt (NRR)

Non-repudiation may obviously be associated to a much wider set of events than electronic delivery, e.g., "access to a document", "modification of an element". In general, non-repudiation is strictly related to the content of the audit log.

Non-repudiation properties are enforced by tokens, named *evidence.* The following tokens are listed:

- Non-Repudiation of Origin (NRO) protects against the originator's false denial of having originated the message. EVIDENCE OF ORIGIN (EOO) is generated by the originator or a TTP on its behalf and **will be held by the recipient**.
- Non-Repudiation of Receipt (NRR) is intended to protect against the recipient's false denial of having received the message. The recipient, or a TTP on its behalf generates EVIDENCE OF RECEIPT (EOR), and **the originator will hold it.**
- Non-Repudiation of Submission (NRS) it is intended to provide evidence that the originator submitted the message for delivery. The delivery agent generates EVIDENCE OF SUBMISSION (EOS) and **the originator will hold it.**
- Non-Repudiation of Delivery (NRD) is intended to provide evidence that the message has been delivered to the recipient. The delivery agent generates EVIDENCE OF DELIVERY (EOD) and the originator will hold it. Similarly, we should be aware that evidence provided by this service couldn't be used to make further deductions about the delivery status without some sort of assumptions in the communication channel.

It is worth noticing that in case of the presence of a delivery agent, this can act as a TTP, and it can create EOO and EOR on behalf of the originator and recipient, respectively.

It is worth noticing that NRO+NRR is in the *direct model* (e.g., in SOA), while NRS, and NRD requires a delivery agent in an *indirect model*. For instance, in SOA models like ESBs, such properties as NRS and NRD may be required. Delivery agents can be classified into

- Transparent, where the delivery agent is performing actions (like semantic mappings, SMTP)
- Non-transparent, like, in Enterprise Service Bus (ESB)-to-ESB communications.

Evidence is used to solve disputes. They are usually implemented by means of *Digital Signatures* (with Qualified Certificates) or *Secure Envelopes*. A TTP can be e.g., a CA, a *Time Stamp Authority* (TSA), a *notary service* (providing evidence on behalf of an actor) or an *Adjudicator* (drives the dispute resolution process). When the TTP is offline (e.g., services of the TTP are used for dispute resolution) the class of non-repudiation protocols are named *Optimistic.* It is worth noticing that protocols exists where the TTP **may** misbehave c.f. M. K. Franklin, *Fair Exchange with semi-trusted third party*, CCS 97 due to an external compromision.

For this ABB, common requirements are as follows:

**Fairness**: each party holds the expected items at the end of the exchange process. Asokan c.f. Asokan, N. 1998. Fairness in electronic commerce. Ph. D. thesis, University of Waterloo.  
defined the following:

- **Strong** fairness, when the exchange is completed, sender A can prove to an arbitrator that recipient B has received (or still can receive) the item, *without any further need of cooperation from either B or any trusted third party.* In other words, there is no need for any further proof. For instance, using a protocol only based on digital signatures of messages is *not fair*. In case of disputes, one party may refuse to provide its signed nonrepudiation token to a judge
- **Weak** fairness, when exchange completed, A can prove that B has received (or still can receive) the item, or otherwise an affidavit can be presented to demonstrate that B misbehaved, or a network failure occurred. We need to have a judge
- **Eventually Strong**: fairness is ensured within the system but with the provision that additional assumptions about the participating parties are made.
- **Efficiency (or Effectiveness)**: if no error occurs, the TTP should not intervene
- **Timeliness** If a transaction has been terminated (or delayed) parties will know the status of the transaction eventually.

The choice of which requirement to use, is left to the system architect, based on a risk analysis, and a Business Impact Analysis.

Several industry standards exist to implement Non-Repudiation. ETSI REM approach and the ISO 13888. The ISO 13888 (SC27) is a specification divided in the following chapters:

- 13888-1 General Definitions
- 13888-2 Non-Repudiation mechanisms using symmetric techniques
- 13888-3 Non-Repudiation mechanisms using asymmetric techniques
- 13888-4 Non-Repudiation policies
- 27037 Guidelines for identification, collection, acquisition, and preservation of digital evidence
- 27042 Guidelines for the analysis and interpretation of digital evidence (also involving chain of custodies)[![](<https://docs.datex2.eu/exchange-2026/images/image093.png>)](<https://docs.datex2.eu/exchange-2026/images/image093.png>)

The ABB is modeled as follows.

[![Non-Repudiation ABB: archimate model](<https://docs.datex2.eu/exchange-2026/images/image094.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image094.jpg>)

Figure 14 - Non-Repudiation ABB: archimate model

A *Data Originator* needs to exchange data with a recipient. Once defined a *Non-Repudiation Scheme*, which is involving the decisions on which fairness property to use, and which token and format. Once decided the *Non-Repudiation Token*, this is exchanged according to the scheme, stored in the *Evidence Storage*, in the form of Evidence. Notably the evidence storage should be *tamper-proof.* Eventually, depending on the scheme chosen, a Trusted Third Party is appointed. If the delivery mode is not direct (e.g., it is not using a channel established using the NODEABB), a *delivery authority* and its corresponding *agent* is involved.

A non-repudiation token SHALL be defined as follows:

[![](<https://docs.datex2.eu/exchange-2026/images/image095.png>)](<https://docs.datex2.eu/exchange-2026/images/image095.png>)

Where [![](<https://docs.datex2.eu/exchange-2026/images/image096.png>)](<https://docs.datex2.eu/exchange-2026/images/image096.png>). In other words, it shall provide an eventual Policy, a function indicating which NR token is used (origin, submission, etc), the sender, A, the receiver, B, the eventual trusted third party, the time of issuing the token, and the time of the action (either originating, submission, or delivery). Q are eventual other data, and the SHA is the application of SHA256 to the entire message (e.g., the signature of the message, see DIABB).

### Tag

Non-Repudiation

### Generic Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| NRABB-1-T | A Non-Repudiation Evidence SHOULD be emitted as the subsequent operation of the action | Risk analysis should define if non-repudiation is needed, or an audit trail is sufficient |
| NRABB-2-T | Evidence MAY be signed | Hashing may be sufficient, in case the evidence storage is within the same trust actor |
| NRABB-3-T | The evidence storage SHALL guarantee the persistence of the data |  |
| NRABB-4-T | The evidence storage SHOULD be tamper-proof |  |
| NRABB-5-T | The non-repudiation token SHOULD contain the information defined in this ABB |  |

### Views

#### Business Process View

The Non-Repudiation is composed by several role and business objects. The roles are the following:

- Data Originator: who is creating or modifying (e.g., manipulating) data
- Data Recipient: who is receiving data and in the need to evaluate non-repudiation
- Delivery Authority: the software agent who is delivering the data, from the originator(s) to the recipient(s). In fact, recipients can be multiple, as a potential infinite list of recipients can manipulate the data
- Evidence Storage: the entity who is responsible to store the evidence and it is known to all the stakeholders.
- Trusted Third Party: the entity who is trusted by all the stakeholders and it is responsible for preparing non-repudiation metadata

The view also covers a contract (the Non-Repudiation Scheme) and a data object, the Token.

It is required that recipient and originator agree on the same trusted third party by defining a common policy in which the trust relationships are expressed. In case of the presence of delivery authorities, a specific trust policy shall be defined. In fact, potential modification to data can be done also by the delivery authorities, acting as data recipients. Moreover, a policy governing the evidence storage is required: how data in transit is protected, how data arrives to the evidence storage (IPC, or via networked services), and which level of guarantee is required. This latter point is important: then the token arrives to the recipient, what is the intended behavior, in case the storage is unavailable? Should the transaction be halted, since it is not possible to deliver to the storage, or the transaction proceeds, risking to not have non-repudiation evidence afterwards? This aspect should be defined.

It is worth noting that Evidence Storage is a meta-actor: evidence can travel along the same message, or in response to a message request, depending on the Message Delivery Pattern.

Evidence Storage may also be an immutable object, in case the evidence is requiring long-term storage. Use of distributed ledgers, or tamper-proof systems may be considered.

**[![](<https://docs.datex2.eu/exchange-2026/images/image097.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image097.jpg>)**

#### Application View

The application view of Non-Repudiation defines the three actors, Client, Server, and (eventual) delivery agent, persisting the Evidence data object. Potentially, both client and server should contain key material to sign the Evidence. In this case, the provisions in key material protection of the DIABB applies.

[![](<https://docs.datex2.eu/exchange-2026/images/image098.png>)](<https://docs.datex2.eu/exchange-2026/images/image098.png>)

#### Technology and Motivation View

The technology and motivation view do not have security considerations.

### Related ABB

\[Consistent Time ABB\] to provide synchronized clocks, needed by all cryptographic algorithms.

### IBB realization

N/A. IBB realization will be provided in future versions of this document.

### Done Checklist

This building block is implemented when the policies defined in the business process view are published and agreed among all the stakeholders.

## M.8 Audit Trail ABB

Name: Audit Trail ABB - ATABB

### Rationale

Each application has specific and known states which are relevant for cybersecurity. For instance, administrator’s login, failure in verifying a certificate, are states which could trigger further investigation for potential cybersecurity incidents. Usually, to perform such analysis, a Security Operation Centre (a SOC) is contacted. SOCs use tools named Security Information and Event Management, SIEM, a collector of log events coming from disparate sources. The way how SIEM works is correlating log entries coming from applications. Each log entry is parsed by the SIEM when it is instructed. Thus, a potential parsing problem or an unknown log entry, may hinder the incident recognition. Moreover, if the data from the log source is tampered with, or it is not reliable, it is impossible to perform forensic analysis. However, the application flow should continue even if the logging transport is unavailable.

To avoid these shortcomings, audit trails are defined. By using unreliable mechanisms, audit trails provide a defined syntax and semantics for the logged data. Having such a syntax allows the creation of parsers already provided by the vendors, while semantics enable forensic analysis. As example, an audit trail for administrator’s login may contain the username of the admin, and crypto-verifiable information guaranteeing the proof of evidence.

The following events SHALL be logged[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#13]:

- Physical Access
- Access Control (login/logout/failed login)
- Backup and Restore
- Configuration Change
- Potential Reconnaissance
- Log system events
- TLS Error
- Rekeying
- Session Management Failures

Each log shall contain the following attributes

- When, date and time in UTC of the log and of the event, in format ISO 8601
- Where, application identification, host IP, dns name, eventual Subject Alternate Name of the X.509 certificate is NODEABB is used. For both source and destination
- Who, the principal performing the action, the identity, and where to prove the existence of the authentication (with link to the identity provider, if available)
- What, the type of event, the outcome (SUCCESS, FAILURE, MAJOR FAILURE) on which resource, with which severity (EMERGENCY, ALERT, INFO)

It is mandatory that the following data SHALL be excluded (even from log events):

- Application source code
- Session identification values
- Access Tokens
- Personal data and personal information
- Passwords
- Connection Strings
- Encryption Keys and Master Secrets
- Bank Account or Payment Card
- Classified Data

[![](<https://docs.datex2.eu/exchange-2026/images/image099.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image099.jpg>)

### Tag

Logging

### Generic Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| ATABB-1-T | A logging system SHALL NOT log sensitive data |  |
| ATABB-2-T | Audit Trails SHALL NOT be signed |  |
| ATABB-3-T | A system SHOULD provide correlation rules |  |

### Views

#### Business Process View

The business process view is composed of a business function that is sending audit trail, shared by the client, who is in charge of sending the audit trail after sending the transaction, and the server, who is in charge of sending the audit trail after processing the transaction. Audit trails are stored in an Audit Record Repository.

In order to implement successfully this building block, a policy of log retention shall be in place. To attain interoperability, the format of the audit trail shall be correctly defined and agreed among the client and the sender, so the same information (semantic-wise and trust-wise) is available for eventual forensic use.

The audit record repository should be regulated by access policies: access to the repository shall be audited as well.

[![](<https://docs.datex2.eu/exchange-2026/images/image100.png>)](<https://docs.datex2.eu/exchange-2026/images/image100.png>)

#### Application View

Similarly, the application view is composed by a server and a client who are sharing a store. Notably this store is not required to be a single point of contact, e.g., shared uniquely among the Clients and Servers. As the audit trails are defined to be interoperable, using the same syntax, semantics, and data source, it can be obviously distributed in different security domains, as long as the governing policies are shared accordingly.

[![](<https://docs.datex2.eu/exchange-2026/images/image101.png>)](<https://docs.datex2.eu/exchange-2026/images/image101.png>)

#### Technology View

The Audit Record Repository shall be protected in best effort by unintentional access. The usage of privileged access solution is strongly suggested, to record the activity of system administrators, according with the EU 2016/679.

[![](<https://docs.datex2.eu/exchange-2026/images/image102.png>)](<https://docs.datex2.eu/exchange-2026/images/image102.png>)

### Related ABB

\[Consistent Time ABB\] to provide synchronized clocks, needed by all cryptographic algorithms and for the timestamp in the audits.

### IBB realization

\[Audit Syntax IBB\] Defining the syntax of the audit trail.

### Done Checklist

This building block is correctly implemented if all the policies defined in the views are implemented and made available. In particular:

- It has been defined a log format
- It has been agreed when to trigger the audit trail
- It has been agreed where the logs are stored
- It has been agreed who can access the logs.

## M.9 Data Classification ABB

Name: Data Classification ABB

### Rationale

Data classification is a practice that gives to a data, information, or a generic hardware or software asset, a label, indicating its sensitivity, and it is part of its lifecycle. In fact, a particular asset can be labelled initially, then reclassified, removed, etc. Different labels may end up in different policies for the access, treatment and safe cancellation of the asset. It is an instrument to define the degree of protection to be implemented. There are several techniques to perform data classification.

Ideally, all data shall be classified in clusters, to assist access control engines to ensure that sensitive information is shared with the appropriate audiences. Examples of data classification is the Traffic Light Protocol (TLP)[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#14]. TLP is a four-dimensional approach to data classification. It starts with the highest level, the Red, indicating that labelled data shall be restricted to a group of users. Then, the Amber+Strict indicates that the data can be disclosed to an organization, which is stricter than Amber, that includes also the clients. The last two, Green and White indicates that the information can be delivered to the community or to the public. The protocol is depicted in Figure 15 The TLP protocol.

Similar approaches can have similar labels with similar semantics such as *confidential, restricted, internal,* and *public.*

[![The TLP protocol](<https://docs.datex2.eu/exchange-2026/images/image103.png>)](<https://docs.datex2.eu/exchange-2026/images/image103.png>)

Figure 15 - The TLP protocol

Classification of information may also be used to provide quality of services, in the context of critical infrastructures where availability is of utmost importance. Certain labels may be treated by specific cybersecurity aspects pushing availability of the information despite of its confidentiality and integrity.

In particular the Commission Delegated Regulation (EU) No 886/2013, Art. 3, defines a list of Road Safety-Related events or conditions (SRT). Although the data is public in nature, the label may suggest the said specific treatment by e.g., prioritizing the communication channel, or vulnerability assessment, to guarantee that the SRTI is delivered to the stakeholders.

Notably, different schemes can be used. Whenever there is the need to interoperate between stakeholders, the TLP protocol SHOULD be used to achieve interoperability.

This building block provides a five-dimensional approach to data classification, enriching the TLP with SRTI dimension. As example, the data “obstacles on the road” can be labelled “TLP:RED:SRTI” when the information firstly arrives from either a sensor or a notification by the user, i.e., it is not yet verified. Subsequently, when the information is confirmed, can be relabelled “TLP:GREEN:SRTI”, indicating that the information shall be routed only through highly trusted devices.

Another example is a data containing contractual information about a data set exchanged throught the NAP. This information is classified TLP:RED unless the contract becomes publicly available.

### Tag

Data Classification

### Generic Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| DCABB-1-T | Data SHALL be classified using a labelling scheme. |  |
| DCABB-2-T | The TLP Protocol SHOULD be used to classify data | If the organization already have a classification scheme, this can be used. |
| DCABB-3-T | The concept of SRTI SHOULD be used when labelling the information |  |

### Views

This is an organizational building block, thus no architectural approach is provided.

### Related ABB

n/a

### IBB realization

n/a

### Done Checklist

This building block is implemented if the classification scheme is defined and all data is classified accordingly.

## M.10 Consistent Time ABB

Name: CTABB

### Rationale

The consistent time ABB provides a means to ensure that the system clocks and time stamps of the many computers in a system exchange are well synchronized. This ABB specifies a synchronization with a median error less than 1 second.

In most of the cybersecurity protocols, the clock synchronization is essential to enjoy the freshness of the messages. For instance, sessions, authentication or authorization tokens are bound to time limit, and if this is not enforced by the stakeholders, an attacker can gain access to the resources. This building block defines the use of the Network Time Protocol (NTP) defined in rfc 5905 (NTPv4).

In NTP, trust is flowing from the primary servers through secondary servers up to the leaf entities. The attacker model defined in the rfc assumes that the attacker can perform active attacks on the network.

[![](<https://docs.datex2.eu/exchange-2026/images/image104.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image104.jpg>)

The system is composed by two devices, a Time Client and a Time Server. Business-wise, time clients agree with one (or eventual more) time servers to synchronize time. Note that the time server is a logical component, all synchronized with root nodes, so there is no restriction on using a single time server.

### Tag

Clock Synchronization

### Generic Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| CTABB-1-T | Each system SHALL be synchronized by using a time server using the NTP protocol |  |

### Views

#### Business Process View

The Business Process View is composed by time clients and time servers that agree on time synchronization. This building block prescribes the use of NTPv4 as business interaction.

[![](<https://docs.datex2.eu/exchange-2026/images/image105.png>)](<https://docs.datex2.eu/exchange-2026/images/image105.png>)

#### Application View

The application view is composed of two generic applications, logically grouped with any service running in the system. Usually, the NTP is configured by the underlying operating system or firmware. Devices with no NTP support SHALL not be used, and the implementation on an application level is discouraged. Frequent checks to eventual charging batteries on IoT sensors not connected to the energy network should be done, to avoid drifts.

[![](<https://docs.datex2.eu/exchange-2026/images/image106.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image106.jpg>)

### Related ABB

All the ABBs defined in these specifications SHALL make use of this Consistent Time.

### IBB realization

n/a, as the technical specifications are defined in this ABB

### Done Checklist

The building block is correctly implemented if the systems are synchronized with a time server synchronized with a root server.

[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#8]: https://csrc.nist.gov/glossary/term/integrity

[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#9]: https://ec.europa.eu/digital-building-blocks/wikis/display/DIGITAL/Standards+and+specifications

[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#10]: Notably, the notion of data to be exchanged does not constrain this ABB to the concept of data in transit. This ABB also covers data at rest.

[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#11]: See: [https://www.w3.org/TR/prov-overview/](<https://www.w3.org/TR/prov-overview/>) Last Accessed Nov 28, 2023.

[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#12]: See, e.g., [https://csrc.nist.gov/projects/cryptographic-standards-and-guidelines](<https://csrc.nist.gov/projects/cryptographic-standards-and-guidelines>)

[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#13]: [https://cheatsheetseries.owasp.org/cheatsheets/Logging\_Cheat\_Sheet.html](<https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html>)

[^/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/#14]: See, [https://www.cisa.gov/news-events/news/traffic-light-protocol-tlp-definitions-and-usage](<https://www.cisa.gov/news-events/news/traffic-light-protocol-tlp-definitions-and-usage>)
