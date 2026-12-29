# Snapshot Push

## Overview

The "Snapshot Push" exchange pattern / FEP at PIM level is based on pushing information by the supplier to the client delivering a snapshot of information, i.e. all currently available information content, to the client. This exchange pattern can be implemented in several platforms: some examples are XML delivering of generated XML files by http/post, or a client exposing a SOAP web service method (e.g. named "PUSH") when currently available data can be sent by the supplier to the client.

This "Snapshot Push" does not manage session life cycle and link monitoring requirements, as well as synchronisation, these features and related requirements are not considered in this pattern. Synchronisation is not needed as implicit by snapshot delivering of currently available information content.

To describe Snapshot Push exchange pattern/FEP at PIM level all features are described in a general abstract format, independently from the specific technology platform in which this model will be implemented (e.g. http/get XML, WebService).

| Features area | Feature | Snapshot Push implemented |
| --- | --- | --- |
| Subscription contract | Contract | N |
|  | Catalogue | N |
| Session | Session life cycle | N |
|  | Link monitoring | N |
| Information management | Operating modes | Periodic or On Occurrence (i.e. Triggered by supplier condition) |
|  | Update methods | Snapshot |
|  | Life cycle management | Y, based on snapshot: new and updated content delivered, outdated data not delivered. |
| Data delivery | Data delivery | Y |
|  | Data request | N |
|  | Large datasets handling | N |
|  | Synchronisation | Y |
| Self-Description | Handshake | N |
| Communication | Compression | To be defined at PSM level |
|  | Communication | To be defined at PSM level |
| Security | Security | To be defined at PSM level after IBBs selection |

Table 9 - Selection of features for Snapshot Push

## Exchange pattern messages definition

### Overall presentation

The information delivery business scenario description and definition imply that data exchange is needed to align the information kept by the supplier system into the client system; for this purpose, an exchange system is used which provides tools enabling message generation and their transfer between supplier and client (see Figure 18).

[![Snapshot Push exchange actors](<https://docs.datex2.eu/exchange-2026/images/image022.png>)](<https://docs.datex2.eu/exchange-2026/images/image022.png>)

Figure 18 - Snapshot Push exchange actors

The "Snapshot Push" exchange pattern is described by the following subclauses.

### Basic exchange pattern

In a snapshot push context the client provides a mechanism to receive data from action taken at a supplier site invoking specific resources / methods offered by the client.

The snapshot push client provides a mechanism to the snapshot push supplier to push currently available data, also called "snapshot" of information, i.e. current information at supplier system or last retrieved information for sampled data (see [Annex F](<https://docs.datex2.eu/exchange-2026/annex/annex-f-data-delivery-background-stateless-and-stateful-information-with-information-life-cycle-management/index.md>)).

In the context of the "Snapshot Push" FEP +EP framework, to enable interoperability among client and supplier, all rules defined in this clause apply.

A snapshot push Client exchange system SHALL realise a snapshot push client interface wich provides a putSnapshotData method.

A snapshot push supplier exchange system SHALL realise a snapshot push Supplier interface which invokes the putSnapshotData Method provided by the snapshot push Client interface to deliver snapshot data.

Figure 19 shows the communication diagram for Snapshot Push FEP + EP.

In this FEP+EP framework the supplier "pushes" messages to the client.

The client shall acknowledge the received message by a return information to the supplier. This return information shall be coded as ExchangeInformation.

> [!NOTE]
>
> This return message is available to bring some exchange information from the client to the supplier which may be used for any further exchange features implementations or application level checks or processing which are out of scope of this document.

The supplier takes the initiative to deliver the data based on application level requirements which determine the needed exchange operating mode (e.g. on occurrence or periodic).

[![Snapshot Push exchange subsystems, interfaces interactions and methods](<https://docs.datex2.eu/exchange-2026/images/image023.png>)](<https://docs.datex2.eu/exchange-2026/images/image023.png>)

Figure 19 - Snapshot Push exchange subsystems, interfaces interactions and methods

### Relevant exchange information in exchange data model

No extra exchange information is needed in this pattern to implement any described features.

Basic exchange data model has been provided to allow the implementation to deliver more payload contents in the same message and further information to allow managing some extra features not required by the basic "Snapshot Push" exchange. The usage of the exchange data model wrapping is for harmonisation with other exchange patterns such as "Simple Push" or "Stateful Push".

A container should be retrieved using basic exchange data model as reported in the previous figure, alternatively a payload may be delivered.

An ExchangeInformation is returned to convey information about exchange operation and connection status.

Exchange Context information related are:

- Supplier related Information

  - Requirement: Supplier identification.
- Client related Information

  - Requirement: Client identification.

Dynamic Information information related are:

- Exchange DynamicInformation (provided both by the client and the supplier) wraps information such as exchangeStatus ("Success", "Fail", "Close Session Request", "Snapshot Synchronisation Request")
- Message Generation timestamp information

  - Requirement: timely, reliable Information, session management.

### Exchanged Messages

- Payload message.

  - Simple payload messages can be exchanged within this FEP+EP.
  - Payload messages should be delivered wrapped into a container (see basic exchange data model in [Annex C](<https://docs.datex2.eu/exchange-2026/annex/annex-c-basic-exchange-data-model-and-data-dictionary/index.md>)) with exchange data.
  - Payload messages contain payload update timestamp which can be used to understand when payload has been updated for error management and processing saving.

## State Diagrams

State diagram are not needed and not developed for stateless FEP+EP as Snapshot Push.

## Features implementation description

This subclause provides a description and the corresponding specification for each feature identified in the context diagram, according to the Snapshot Pull exchange architecture. The following features are specified:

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

Link monitoring is not managed for the current EP+FEP.

### Information management

#### Operating modes

Available operating mode for Snapshot Push is "Periodic", or "On Occurrence" (i.e. a condition triggered based on supplier) Push-based on supplier-side conditions.

#### Update methods

Available updated method is Snapshot, i.e. retrieval of only currently valid data.

#### Life cycle management

Currently available information is included in the payload at supplier system to prepare message delivery; this can be done at time-out on a cycle basis or at specific triggering condition as "data updated" condition.

For life cycle management information, snapshots include all active information, outdated information is not delivered in content.

For sampled information the snapshot information contains last sampled data available at supplier site.

Information management for Snapshot Push is implemented as follows: when client gets snapshot of last updated/created items including all active items, it has to check for information which has been removed from payload to deduce it had been invalidated (i.e. closed or cancelled).

### Data delivery

#### Data delivery

For all clients which have an active subscription, whenever a payload delivery condition is triggered, the supplier system shall manage the creation of a payload push message in a MessageContainer and shall deliver it by its SnapshotPush supplier interface to the corresponding snapshoPush method available via the SnapshotPush client interfaced.

Figure 20 illustrates the sequence diagrams which describes the interaction amont exchange supplier and its clients.

[![Snapshot Push sequence diagram: Information management at supplier side](<https://docs.datex2.eu/exchange-2026/images/image024.png>)](<https://docs.datex2.eu/exchange-2026/images/image024.png>)

Figure 20 - Snapshot Push sequence diagram: Information management at supplier side

> [!NOTE]
>
> Snapshot Push message generation may create different payload based on the client to which messages are to be delivered based on subscription information. Optional payload delivery processing based on ExchangeInformation and client subscriptions information are out of scope of this FEP+EP specification and are not described.

The client may verify the message delivered by the supplier and shall return an ExchangeInformation message to the supplier with information back to the supplier about the delivered message, i.e. return status and exchange status defined in basic exchange data model, which may be processed by the supplier to implemente optional exchange checks.

> [!NOTE]
>
> ExchangeInformation provided by the supplier and client may optionally be checked to implement optional features enabled by Supplier and defined by Supplier and Client in the optional Subscription process which is out of scope of this FEP+EP specification.

> [!NOTE]
>
> ExchangeInformation delivered in the return message by the snapshot push client may contain any information which can be used to inform the snapshot push supplier about any client request processing, which may be implemented in an optional check. Optional processing to deliver payload information based on agreements among client and supplier may be implemented by the supplier based on offline subscription agreements. These processing description and specification are out of scope of this FEP+EP specification.

#### Data request

Not implemented in this pattern.

#### Large datasets handling

Not described in this pattern at PIM level. May be implemented at PSM level (see optimisation subclause).

#### Synchronisation

Implicit synchronisation is available as only currently available elements are retrieved by Snapshot Push.

### Self-Description

Handshake is not available.

### Communication

Communication features are implemented at PSM level, they are relevant for the specific platform chosen on which the exchange pattern will be implemented (e.g. http/XML, Web Services SOAP, REST, etc.).

### Security

Security features are to be specified after specific IBBs are chosen besides the functional behaviour and are fully described at PSM level.

### General optimisation issues

Some exchange pattern features of any context diagrams features groups (e.g. information management, data delivery etc.) allow the implementation of general optimisation such as processing saving and bandwith.

Payload timestamp information is available for client-side processing optimisation made at the application level.

Push message may be generated for all clients reducing processing resources at the supplier-side.

No extra optimisation issues are considered in this EP+FEP.

## Snapshot Push SOAP webservices PSM definition

The "Snapshot Push" SOAP web services implementation is defined according to the "Snapshot Push" FEP + EP PIM description which is described at **Snapshot Push section of Exchange 2020 PIM,** where "Snapshot Push" exchange system functional characteristics and features are fully described.

In the "Snapshot Push" SOAP webservice exchange interface, the SOAP WSDL client method to implement putSnapshotData shall be the WSDL method named "putSnapshotData" which shall accept as input a "MessageContainer" XML message data structure and shall return an "ExchangeInformation" XML message data structure.

Messages are implemented by SOAP protocol adding SOAP envelope information. The corresponding WSDL file is given in [ANNEX I.3](<https://docs.datex2.eu/exchange-2026/annex/annex-i-wsdl-definition/index.md#i3-snapshot-push-soap-wsdl-definition>).

Specific xsd definition profiled for the Snapshot Push FEP+EP are available here.

> [!NOTE]
>
> Full model xsd definitions for Basic Exchange Data Model MessageContainer are available in Annex J, FEP+EP profiled xsd are strongly suggested to reduce data redundancy and enable clearer data exchange to implement.
