# Snapshot Pull

## Overview

The "Snapshot Pull" EP+FEP at PIM level is based on information retrieval by a client from a supplier which delivers a snapshot of information, i.e. all currently available information content, to the client. It can be implemented in several platforms: some examples are XML retrieval of generated XML files by http/get, or supplier exposing a SOAP Web Service method (e.g. named "PULL"), from which currently available data is retrieved by the client.

This "Snapshot Pull" does not manage session life cycle and link monitoring requirements, as well as synchronisation. This feature and related requirements are not considered in this pattern, synchronisation is not needed as implicit when delivering snapshots of currently available information content.

To describe the Snapshot Pull EP+FEP at PIM level all features are described in a general abstract format, independently from the specific technology platform this model will be implemented with (e.g. http/get XML, WebService).

| Features area | Feature | Snapshot Pull implemented |
| --- | --- | --- |
| Subscription contract | Contract | N |
|  | Catalogue | N |
| Session | Session life cycle | N |
|  | Link monitoring | N |
| Information management | Operating modes | Periodic or On Occurrence (i.e. triggered by client conditions) |
|  | Update methods | Snapshot |
|  | Life cycle management | Y, based on snapshot: new and updated content<br>delivered, outdated<br>data not delivered. |
| Data delivery | Data delivery | Y |
|  | Data request | N |
|  | Large datasets handling | N |
|  | Synchronisation | Y |
| Self-Description | Handshake | N |
| Communication | Compression | To be defined at PSM level |
|  | Communication | To be defined at PSM level |
| Security | Security | Defined at PSM after IBBs Selection |

Table 8 - Selection of features for Snapshot Pull

## Exchange pattern messages definition

### Overall presentation

The information delivery business scenario description and definition states that data exchange is needed to align the information kept by the supplier system into the client system. For this purpose an exchange systems is used which provides tools enabling messages generation and their transfer between supplier and client.

[![Snapshot Pull exchange actors](<https://docs.datex2.eu/exchange-2026/images/image018.png>)](<https://docs.datex2.eu/exchange-2026/images/image018.png>)

Figure 14 - Snapshot Pull exchange actors

The "Snapshot Pull" exchange pattern is described in the following subclauses.

### Exchange pattern definition

In a snapshot pull contex the supplier exchange system provides a mechanism to retrieve currently available and valid data (i.e. a snapshot of information) from action taken at client side, which will invoke this specific mechanism offered by the supplier.

In the context of the "Snapshot Pull" FEP +EP framework, to enable interoperability among client and supplier, all rules defined in this clause apply.

A snapshot pull supplier exchange system shall realise a snapshot pull supplier interface which provides a "pullSnapshotData" method which implements the snapshot pull mechanism.

A snapshot pull client exchange system shall realise a snapshot pull client interface which invokes the "pullSnapshotData" Method provided by the snapshot pull supplier interface to retrieve snapshot data.

Figure 15 shows the communication diagram for Snapshot Pull FEP + EP.

In this FEP+EP framework the client "pulls" messages from the supplier.

The client shall deliver in the pull request no information to the supplier.

The Supplier shall retun the client pull request by delivering a "MessageContainer" information which includes ExchangeInformation.

> [!NOTE]
>
> This return message is available to bring some information from the client to the supplier, e.g. exchange information, which may be used for any further exchange features implementations or application level checks or processing which are out of scope of this FEP+EP specification.

[![Snapshot Pull exchange subsystems, interface interactions and methods](<https://docs.datex2.eu/exchange-2026/images/image019.png>)](<https://docs.datex2.eu/exchange-2026/images/image019.png>)

Figure 15 - Snapshot Pull exchange subsystems, interface interactions and methods

The client takes the initiative to retrieve the data based on application level requirements which determine the needed exchange operating mode (e.g. on occurrence, condition triggered or periodic).

### Relevant exchange information in exchange data model

No exchange information is needed in this pattern to implement data delivery features. Nevertheless "Basic Exchange Data Model" has been provided to allow the implementation to deliver more than one payload content on the same message and further information to allow managing extra features not required by the Snapshot Pull exchange.

A "MessageContainer" instance should be retrieved using the basic exchange data model as reported in Figure 15, alternatively a payload may be retrieved without any further information.

Information related to Exchange that should be managed to make application development easier are fully described in basic exchange data model.

Exchange Context information related are:

- Supplier related Information

  - Requirement: Supplier identification.

Dynamic Information information related are:

- Exchange DynamicInformation (provided both by the client and the supplier) wraps information such as exchangeStatus ("online", "offline", "undefined", etc.)
- Message Generation timestamp information

  - Requirement: reliable Information.

### Exchange messages

- Payload Message.

  - Payload messages should be delivered wrapped into a container (see basic exchange data model in the normative [Annex C](<https://docs.datex2.eu/exchange-2026/annex/annex-c-basic-exchange-data-model-and-data-dictionary/index.md>) with exchange data).
  - Payload messages may contain payload update timestamp which can be used to understand when payload has been created/updated for error management and processing saving.

## State Diagrams

State diagram are not needed and not developed for stateless FEP+EP as Snapshot Pull.

## Features implementation description

### Overview

This subclause provides a description and the corresponding specification for each feature identified in the context diagram, according to the Snapshot Pull exchange architecture. The following features are specified:

- Subscription contract;
- Subscription (also known as session);
- Information management;
- Data delivery;
- Communication/protocol.

### Subscription contract

#### Contract

Managed offline, not automated. It assumes information for controls to be implemented in client to assess the identity of supplier and authenticate the supplier request in message exchange.

#### Catalogue

Managed offline, not automated.

### Session

#### Session life cycle

No session is managed for the current EP+FEP.

#### Link monitoring

Link monitoring is not managed for the current EP+FEP.

### Information management

#### Operating modes

Available operating mode for client Pull is Periodic, or On Occurrence (i.e. a condition triggered based on client). Pull-exchange based on client-side conditions.

#### Update methods

Available update method is Snapshot, i.e. retrieval of only currently valid data.

#### Life cycle management

Currently available information is included in the payload at a supplier system to prepare message delivery. It can be done at time-out on a cycle basis or at specific triggering condition as "data updated" condition.

For life cycle management information, a snapshot includes all active information, outdated information is not delivered in content.

For sampled information the snapshot information contains last sampled data available at supplier site.

Whenever a condition is raised the supplier system triggers it to the supplier to manage the creation of a payload pull delivery message (see Figure 16).

[![Snapshot Pull Payload delivery creation: information management at supplier side](<https://docs.datex2.eu/exchange-2026/images/image020.png>)](<https://docs.datex2.eu/exchange-2026/images/image020.png>)

Figure 16 - Snapshot Pull Payload delivery creation: information management at supplier side

Information management for Snapshot Pull at client side is implemented as follows: when a client gets a snapshot of the last updated/created items it includes all valide active information: information which had been delivered and which is not available in the last delivered payload shall not be considere after last devlivery, i.e. it had been invalidated either as closed or cancelled information.

### Data delivery

#### Data delivery

The sequence diagram for data delivery is as follows in Figure 17:

[![Snapshot Pull sequence diagram for data retrieval: implicit data delivery](<https://docs.datex2.eu/exchange-2026/images/image021.png>)](<https://docs.datex2.eu/exchange-2026/images/image021.png>)

Figure 17 - Snapshot Pull sequence diagram for data retrieval: implicit data delivery

When a pullSnapshotData request is triggered from the client to the interface method on supplier SnapshotPull interface, the corresponding snapshot payload(s) available shall be delivered as return message by the supplier enclosed in a MessageContainer.

> [!NOTE]
>
> Depending on implementation (e.g. http /get of XML static files generated at supplier side) the payload message is generated by the supplier based on conditions which are only managed by the supplier (e.g. event update or data gathered at the supplier side). In these cases, extra information can be available to implement some optimisation such as bandwidth saving by not transferring the same data in case no update had been generated. This aspects will be describe when applicable for PSM mapping.

> [!NOTE]
>
> ExchangeInformation delivered in the return message by the supplier may contain any information which can be used to inform the client about client request processing which may be implemented in an optional pullRequest check. A processing for delivery based on client may be implemented by the supplier based on ExchangeInformation and offline subscription agreements. Any processing description for payload delivery based on client which can be implemented on supplier side based on any subscription agreement among client and supplier, are out of scope of this FEP+EP specification.

#### Data request

Not implemented in this pattern.

#### Large datasets handling

Not described in this pattern at PIM level (it may be implemented at PSM level as optimisation).

#### Synchronisation

Implicit synchronisation is available as only currently available elements are retrieved by Snapshot Pull.

### Self-description

Handshake is not available.

### Communication

Communication feature are implemented at PSM level, they are relevant for the specific platform chosen on which the exchange pattern will be implemented (e.g. http/XML, Web Services SOAP, REST, etc.).

### Security

Security features are to be specified after specific IBBs are chosen besides the functional behaviour and are fully described at PSM level.

### General optimisation issues

Some exchange pattern features of any context diagrams features groups (e.g. information management, data delivery etc.) allow the implementation of general optimisation such as processing saving and bandwith.

Payload timestamp information is available for client-side processing optimisation made at the application level.

Pull message may be generated for all clients reducing processing resources at the supplier-side.

No extra optimisation issues are considered in this EP+FEP.

## Snapshot Pull SOAP webservices PSM definition

The "Snapshot Pull" SOAP web services implementation is defined according to the "Snapshot Pull" FEP + EP PIM description which is described at **Snapshot Pull Section of Exchange 2020 PIM,** where "Snapshot Pull" exchange system functional characteristics and features implementation are fully described.

In the "Snapshot Pull" SOAP webservices exchange interface, the SOAP WSDL supplier method to implement pullSnapshotData shall be the WSDL method named "pullSnapshotData" which shall not require any input and shall return a "MessageContainer" information XML message data structure.

Messages are implemented by SOAP protocol adding SOAP envelope information. The corresponding WSDL file is given in [ANNEX I.2](<https://docs.datex2.eu/exchange-2026/annex/annex-i-wsdl-definition/index.md#i2-snapshot-pull-soap-wsdl-definition>) of the present document.

Specific xsd definition profiled for the Snapshot Pull FEP+EP are available here.

> [!NOTE]
>
> Full model xsd definitions for Basic Exchange Data Model MessageContainer are available in [Annex J](<https://docs.datex2.eu/exchange-2026/annex/annex-j-xml-schemas-for-exchange-related-content/index.md>), FEP+EP profiled xsd are strongly suggested to reduce data redundancy and enable clearer data exchange to implement.

An alternative implementation of Snapshot Pull is the "Snapshot Pull with simple http server" profile definition which specification are described at [Annex K](<https://docs.datex2.eu/exchange-2026/annex/annex-k-snapshot-pull-with-simple-http-server-profile-definition/index.md>)
