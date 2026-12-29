# Terms and abbreviations

For the purposes of this document, the following terms and definitions apply.

ISO and IEC maintain terminological databases for use in standardization at the following addresses:

- ISO Online browsing platform: available at [https://www.iso.org/obp](<https://www.iso.org/obp/ui>)
- IEC Electropedia: available at [http://www.electropedia.org/](<http://www.electropedia.org/>)

## Terms

### business scenario

high level description of the interactions that can exist within a system being analysed or between the system and external entities (called actors) in terms of business functions

> [!NOTE]
>
> See also [use case](<#use-case-uc>).

### client

entity that receives the information

> [!NOTE]
>
> It is represented in the information delivery *business scenario*.

### functional exchange profile (FEP)

selection of data exchange features for a particular *business scenario*

### http server

software application that provides content to client applications by using the HTTP protocol

### interoperability domain

pair of *functional exchange profile (FEP)* and platform selected for implementing a data exchange subsystem

> [!NOTE]
>
> Each platform specific model (PSM) document defines an interoperability domain, which ensures that two implementations of this PSM are interoperable and can successfully exchange payload.

### payload content model (content model)

UML definition of the data structures that can be used to describe travel and traffic information to be exchanged in an exchange system

### payload publication (payload)

bundle of information that is exchanged between two exchange systems containing an instance of the *content model*

### platform independent model (PIM)

document describing the abstract model of the standardised data exchange process in a platform-independent way

> [!NOTE]
>
> This definition is specific to this document.

### platform specific model (PSM)

document providing the implementation details of a *functional exchange profile (FEP)* described in a *platform independent model (PIM)* for a concrete platform

> [!NOTE]
>
> This definition is specific to this document.

### profile-to-platform mapping

act of defining an *interoperability domain*

### pub/sub

publish-subscribe pattern

### pull exchange

exchange pattern where the exchange of information is originated by the client

### push exchange

exchange pattern where the exchange of information is originated by the *supplier*

### simple push

push-based exchange pattern where that does not require state to be maintained

### snapshot

set of data providing all of the last known state as opposed to providing partial changes

> [!NOTE]
>
> This definition is specific to this document.

### snapshot pull

pull-based exchange pattern where only the last snapshot version is exchanged

### snapshot push

push-based exchange pattern where only the last snapshot version is exchanged

### stateful push

push-based exchange pattern where data describing a communication session is maintained across successive communication within that session

### supplier

entity that provides the information

> [!NOTE]
>
> It is represented in the information delivery *business scenario*.

### use case (UC)

set of operational interactions between entities (called actors) and a system to ease understanding the main functions behind such interactions

## Abbreviations

| Abbreviation | Definition |
| --- | --- |
| ASN.1 | Abstract Syntax Notation One |
| BUC | Business use case |
| FEP | Functional Exchange Profile |
| HTTP | Hypertext Transfer Protocol |
| ICT | Information and Communication Technology |
| IP | Internet Protocol |
| ITS | Intelligent Transport Systems |
| MDA | Model Driven Architecture |
| PIM | Platform Independent Model |
| PSM | Platform Specific Model |
| REST | Representational State Transfer |
| RPC | Remote Procedure Call |
| SOAP | Simple Object Access Protocol |
| TCC | Traffic Control Center |
| TMC | Traffic Management Center |
| TIC | Traffic Information Center |
| TCP | Transmission Control Protocol |
| TMP | Traffic Management Plan |
| UC | Use case |
| UDDI | Universal Description Discovery and Integration |
| UDP | User Datagram Protocol |
| UML | Unified Modeling Language<br>Specified in ISO/IEC 19505 |
| VMS | Variable Message Sign |
| W3C | World Wide Web Consortium |
| WSDL | Web Service Definition Language |
| WSIL | Web Services Inspection Language |
| WSS | Web Services Security |
| XML | eXtensible Markup Language |
