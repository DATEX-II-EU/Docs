# Simple CIS

## Overview

Simple CIS FEP+EP PIM is based on description of interactions which enable service request and feedback exchange among a service requester and one to many service providers as illustrated in informative [Annex H](<https://docs.datex2.eu/exchange-2026/annex/annex-h-collaborative-its-services-exchange-patterns/index.md>).

It can be implemented in several technological platforms with specific interactions methods, e.g. SOAP WebService methods.

The simple CIS FEP+EP frameworks enables a common communication interface to embed ITS service request and feedback in a way that two or more TMC, TIC or SP systems can perform in a common interoperable way.

Simple CIS FEP +EP framework is not designed to implement Data Delivery business scenario but it may be based on payload content which is assumed to be exchanged by Data Delivery which can be enabled by Data Delivery FEP+EP. Only Specific features enabling CIS are described and introduced for Simple CIS. Feature which are not related to this FEP+EP are martked as "Not applicable" in Table 9.

To describe the EP+FEP at PIM level all features are described in a general abstract format, independently from the specific technology platform in which this model will be implemented. (e.g. http/get XML, WebService).

| **Features Area** | **Feature** | **Simple Push available** |
| --- | --- | --- |
| Subscription contract | Contract | N |
|  | Catalogue | N |
| Session | Session life cycle | N |
|  | Link monitoring | N |
| Information management | Operating modes | Not applicable |
|  | Update methods | Not applicable |
|  | Life cycle management | Not applicable |
|  | Support information processing | Y |
|  | Distributed transaction | Y, not atomic transactions |
| Data delivery | Data delivery | Not applicable |
|  | Data request | Not applicable |
|  | Large datasets handling | Not applicable |
|  | Synchronisation | Not applicable |
| Self-Description | Handshake | N |
| Communication | Compression | At PSM level |
|  | Communication | At PSM level |
| Security | Security | At PSM level to be defined after IBBs |

Table 14 - Selection of features for Simple Push

## Exchange pattern and messages definition

### Overall presentation

"Simple CIS" FEP+EP enable 1 service requester node to implement CIS service sequest interaction for 1 to several service providers.

The interaction is described as the CIS service requester addressing all involved CIS service providers through their Simple CIS Exchange interfaces which provides methods to deliver service requests from a requester to a multiplicity of service providers (Figure 31).

[!["Simple CIS" exchange actors](<https://docs.datex2.eu/exchange-2026/images/image035.png>)](<https://docs.datex2.eu/exchange-2026/images/image035.png>)

Figure 31 - "Simple CIS" exchange actors

The "Simple CIS" exchange pattern is described in the following subclauses.

### Basic exchange pattern

In a "Simple CIS" context, the service provider provides a mechanism to receive a service request from action taken at a service requester site. This will result in the service requester invoking specific methods /resource offered by the service provider. On the reverse side a mechanism is also needed to enable the service provider to feed back the result of processing or action triggered by the service request, so the service requester itself provides a mechanism to receive a service feedback from the involved service providers when their actions or processes results are available.

Figure 32 shows the communication diagram for "Simple CIS" FEP + EP.

In this FEP+EP framework the service requester deliver a service request trigger to the service provider and the service provider delivers service feedback information to the service requester.

Therefore the "Service Requester" logically "pushes" "CIS Service Requests" messages, embedded in a "MessageContainer", to the "Service Provider" which shall acknowledge the reception of such messages by a return message, embedded in an "ExchangeInformation". This exchange information return message is available to bring information back from the "Service Provider" to the "Service Requester", such as failure, success. Return message information is logically described in this PIM, while implementation will be defined at PSM level.

At the same time, the involved "Service Providers" logically push "CIS Service Feedback" messages, embed in a "Message Container" to the "Service Requester" which symmetrically shall acknowledge the reception of suche messages by a return message, embedded in an "ExchangeInformation". This exchange information return message is available to bring some information back to the "Service Provider" which management is not relevant to this FEP+EP and is not described in this document.

The management of any further workflow based on any processing or action errors is in this workflow framework pattern based on CIS "Service Feedback" is only in charge of the "Service Requester" System and is defined at application level based on the specific application requirements needed to enable the specific collaborative ITS services.

In the context of this "Simple Push" FEP +EP framework, to enable interoperability among CIS service requester and CIS service providers, all rules defined in this clause apply.

Any simple CIS service provider exchange system SHALL realise a simple CIS service provider interface which provides a putCISServiceRequest method.

Any simple push service requester exchange system SHALL realise a simple cis service requester interface which can invoke the putCISServiceRequest method provided by the simple cis service provider interface to deliver cis service request to trigger action/process by the service provider systems.

Any simple CIS service requester exchange system SHALL realise a simple CIS service requester interface which provides a putCISServiceFeedback method.

Any simple CIS service provider exchange system SHALL realise a simple CIS service provider interface which can invoke the putServiceRequest method provided by the simple CIS service requester interface to deliver CIS service feedback to the service requester systems.

Figure 32 shows the communication diagram for simple push FEP + EP.

In this FEP+EP framework the service requester "pushes" service requests messages to the service provider and the service provider "pushes" service feedback messages to the service requester.

Both service provider and service requester shall acknowledge the received service request or service feedback messages by a return information to the corresponding counterpart, i.e. respectively to the service requester and to the service provider. This return information shall be coded as ExchangeInformation.

> [!NOTE]
>
> This return message is available to bring some exchange information back from the receiver system which may be used for any further exchange features implementations or application level checks or processing and/or workflow management decision in CIS implementation which are out of scope of this document.

[![Simple CIS exchange subsystems, interface interactions and methods](<https://docs.datex2.eu/exchange-2026/images/image036.png>)](<https://docs.datex2.eu/exchange-2026/images/image036.png>)

Figure 32 - Simple CIS exchange subsystems, interface interactions and methods

### Relevant exchange information from exchange data model

#### Overview

Basic exchange data model has been provided to allow the implementation to enable CIS features to support information processing and enable distributed transactions features.

CIS Information embed all information needed to request for specific processing and to enable workflow management to support transaction negotiation processes by service request and service feedback messages.

Exchange information enables to deliver the Exchange context of involved service requester and service providers to enable orchestration of ITS services supply and exchange dynamic information which enables general exchange status information to monitor transactions negotiation or service processing in general.

#### Exchange information

Some non-mandatory information which should be managed in the exchange information for easy application development are fully described in basic exchange data model:

- Service Provider Identification

  - Requirement: Supplier identification. (String)
- Client Identification

  - Requirement: Client identification. (String)
- *Exchange Information (provided both by the client and the supplier) wraps exchange and exchange status information "Success", "Fail", "Close Session Request", "SessionId"*
- Generation timestamp information

  - Requirement: timely, reliable Information

#### CIS information

- Service Request

  It provides the reference to element to be processed and the requested action, also addressing the service for which the action is triggered:
- Predefined service

  - Requirements: Support for information processing, Distributed transaction
- Requested Action

  - Requirements: Support for information processing, Distributed transaction, Distributed atomic transaction
- Service Feedback

  - Requirements: Support for feedback on information processing, Distributed transaction,
- Service request status

  - Requirements: Support information processing, Support for feedback on information processing, Distributed transaction

### Exchanged messages

Different messages or supplier / client interactions (invoked method) are exchanged in Simple Push which are needed to manage synchronisation, payload exchange, link monitoring. These are formally contained in pushed messages to a client from a supplier or in return messages from client to supplier.

| Interaction<br>message | Direction<br>requester provider | Designation | Description | Exchanged<br>information | Optional |
| --- | --- | --- | --- | --- | --- |
| Service Request | Direct | putCISServiceRequest | Push delivery of a service request, which has to be delivered from service requester to the service provider.<br>CIS Information is delivered in the specific container to address the instruction to process information and/or implement the requested service.<br>Exchange information such as requester and service provider identification and exchange status are provided to easy controls. | Message Container including:<br>Payload (optional when not delivered in former Data Delivery Exchange) +<br>CIS Information (Mandatory service request information)<br>\+<br>Exchange<br>Information with relevan information to enable exchange feaatures | N |
| Service Feedback | Return | putCISServicefeedback | Push delivery of a CIS Service Feedback.<br>CIS service feedback Information is delivered in the specific container to address the status and result of processing and /or and/or implementation of the requested service.<br>Exchange information such as client and supplier identification and exchange status may be provided to easy exchange related controls. | Message Container including:<br>Payload (optional when not delivered in Data Delivery Exchange)<br>\+<br>CIS Information (Mandatory service feedback information)<br>\+<br>Exchange<br>Information with relevan information to enable exchange features | N |
| Exchange Information Return | Return<br>(Direct on Service Feedback) | D2Exchange Infomation | Exchange information is returned from client to supplier to provide return status i.e. Success, Fail and exchange context information to easy controls such as supplier and client identification. | Exchange<br>Information | N |

Table 15 - List of messages types and detailed content

## State Diagrams

State diagram are not needed and not developed for stateless FEP+EP as Simple CIS.

## Features implementation description

### Overview

This subclause provides a description and the corresponding specification for each feature identified in the context diagram, according to the Simple Push data exchange architecture. The following features are specified:

- Subscription contract;
- Subscription (also known as session);
- Information management;
- Data delivery;
- Communication/protocol.

### Subscription contract

#### Contract

Managed offline, not automated. It assumes information for controls to be implemented in client to assess the identity of supplier and authenticate the supplier request in messages exchange.

#### Catalogue

Managed offline, not automated.

### Session

#### Session life cycle

No session is managed for the current EP+FEP.

#### Link monitoring

Not managed in this EP+FEP.

### Information management

#### Overview of information management features

CIS features implementation is based on Service Request and Service Feedback implementation.

As explained in [Annex H](<https://docs.datex2.eu/exchange-2026/annex/annex-h-collaborative-its-services-exchange-patterns/index.md>) , besides Exchange actors involvement "Collaborative ITS Services" workflow management to support information process and transactions features involves application level management. These application level checking and triggers, which are needed to implement control and triggers to start exchange features, are considered existing and are not described in this document, which only assumes these processing and triggering functions are needed and implemented at "Service Requester System" and "Service Provider System" and are only indicated in the sequence diagrams as placeholders to support understanding of exchange workflows.

> [!NOTE]
>
> Application level triggers and checkings are depending on specific payload domain which is managed in the exchange and can be specified only based on the payload content itself which is out of scope of this document. Examples of specific domain information are referred in the Basic Exchange Data Model CIS Information (ref. [Annex C](<https://docs.datex2.eu/exchange-2026/annex/annex-c-basic-exchange-data-model-and-data-dictionary/index.md>) ) as predefined services such as: VMS message processing, information broadcast delivery or traffic management plans activation and implementation.

Figure 33 describes the interaction to implement a service request from the "Service Requester System" to one up to many "Service Provider Systems" by the "Simple CIS" exchange.

After the application level "Service Requester" system has triggered the "Service Request" exchange management, at first outcome it will receive the information that Service Request have been delivered to involved "Service Provider" systems, or some errors happened or had been recognised by the "Service Provider" systems in the service request itself. Returned "Exchange Information" is the first outcome of the Service Request delivery to the Service Provider and Service Provider System.

For CIS it is also assumed that at "Service Requester System" some application level management of service requests which had been delivered is needed and feedback and error/timeout management is done as application level implementation. The outcomes of such management will lead some application logic to decide the next workflow and exchange action needed but are not described in this specification.

[![Simple CIS sequence diagram for Service Request](<https://docs.datex2.eu/exchange-2026/images/image037.png>)](<https://docs.datex2.eu/exchange-2026/images/image037.png>)

Figure 33 - Simple CIS sequence diagram for Service Request

As stated above only interaction among "Exchange Interfaces" i.e. Service Requester and Service Provider are considered normative for the specific FEP+EP in this document. Other interaction are assumed but are dependent on application logic and requirements which are external to the exchange system which are not in the scope of this document. General aspect for CIS and some application level workflow requirements are described at [Annex H](<https://docs.datex2.eu/exchange-2026/annex/annex-h-collaborative-its-services-exchange-patterns/index.md>).

Figure 34 describes the interaction to implement a service feedback from the "Service Provider System" to the "Service Requester System" by the "Simple CIS" exchange.

After the application level "Service Provider" system has delivered the feedback to the "Service Requester" exchange management, at first outcome it will receive the information that service feedback have been delivered to the "Service Requester" system or some errors happened or had been recognised by the "Service Requester" systems in the service feedback itself. Returned Exchange Information is the first outcome of the "Service Feedback" delivery to the Service Requester and Service Requester System.

For CIS it is also assumed that at "Service Requester System" some application level management of service feedbacks which had been delivered is needed and feedback and error/timeout management is done as application level implementation. The outcomes of such management will lead some application logic to decide the next workflow and exchange action needed but are not described in this specification.

[![Simple CIS sequence diagram for Service Feedback](<https://docs.datex2.eu/exchange-2026/images/image038.png>)](<https://docs.datex2.eu/exchange-2026/images/image038.png>)

Figure 34 - Simple CIS sequence diagram for Service Feedback

#### Support information processing

While the workflow to enable the support to information processing is defined in [snapshot-push data delivery](<https://docs.datex2.eu/exchange-2026/information-delivery/snapshot-push/index.md#data-delivery>), the information needed to enable such information process are described in the Basic Exchange Data Model at [Annex C](<https://docs.datex2.eu/exchange-2026/annex/annex-c-basic-exchange-data-model-and-data-dictionary/index.md>), specifically at CIS Information description.

Predefined services are possible as well as not predefined services, which are enabled by specific attributes in the CIS Information classes.

#### Distributed transaction

While the workflow to enable the support to distribute not atomic transactions processing is defined in [snapshot-push data delivery](<https://docs.datex2.eu/exchange-2026/information-delivery/snapshot-push/index.md#data-delivery>), the information needed to enable such information process are described in the Basic Exchange Data Model at [Annex C](<https://docs.datex2.eu/exchange-2026/annex/annex-c-basic-exchange-data-model-and-data-dictionary/index.md#c25-the-cisinformation-class-diagram>), specifically at "CIS Information" description.

Predefined services are possible as well as not predefined services, which are enabled by specific attributes in the "CIS Information" classes.

#### Data delivery

Not managed in this EP+FEP.

In Simple CIS FEP+EP PIM it is assumed that data delivery requirements to deliver data to be processed are enabled by a parallel Data Delivery exchange and referenced in CIS Information to specify the relative processing action, despite payload data can be also delivered in a Service Request or Service Feedback when needed by specific application level management, it can be assumed delivered in a previous exchange. The responsibility of data availability to support actions and processing requests are assumed to be in charge of the "Service Requester System" itself.

### Self-Description

Handshake not available.

### Communication

Communication features are implemented at PSM level, they are relevant to the specific Platform chosen on which the Exchange pattern will be implemented (e.g. http/XML, Web Services SOAP, REST).

### Security

Security features are to be specified after specific IBBs are chosen besides the functional behaviour and are fully described at PSM level.

## "Simple CIS" SOAP webservices PSM definition

In the "Simple CIS" SOAP webservices exchange interface at service provider side:

- The SOAP WSDL method to implement putCISServiceRequest shall be the wsdl method named " putCISServiceRequest" which shall accept as input an "MessageContainer" XML message data structure and shall return an "ExchangeInformation" XML message data structure.

In the "Simple CIS" SOAP webservices exchange interface at service requester side:

- The SOAP WSDL method to implement putCISServiceFeedback shall be the wsdl method named "putCISServiceRequest" " which shall accept as input an "MessageContainer" XML message data structure and shall return an "ExchangeInformation" XML message data structure.

Messages are implemented by SOAP protocol adding SOAP envelope information.

The corresponding WSDL file is given in [ANNEX I.6](<https://docs.datex2.eu/exchange-2026/annex/annex-i-wsdl-definition/index.md#i6-simple-cis-soap-wsdl-definition>)

Specific xsd definition profiled for the Simple CIS FEP+EP are available here.

> [!NOTE]
>
> Full model xsd definitions for Basic Exchange Data Model MessageContainer are available in [Annex J](<https://docs.datex2.eu/exchange-2026/annex/annex-j-xml-schemas-for-exchange-related-content/index.md>), FEP+EP profiled xsd are strongly suggested to reduce data redundancy and enable clearer data exchange to implement.
