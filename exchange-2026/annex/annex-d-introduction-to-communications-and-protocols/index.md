# Annex D (informative) Introduction to communications and protocols

## D.1 Overview

This informative annex includes a description of solutions and options that can give an answer to the data exchange requirements, and should allow to the exchange specification the identification of the most used technologies and standards that might be used to address those features.

At this level the data exchange protocol does not define any new specification. Instead, it identifies solutions based on the following principles:

- Security should be delivered by the communication layer;
- Identify the standards and technologies that fit to our requirements and features;
- Describe in general the technology that can be used. However, each PSM document should identify in detail how the technology can be implemented.

## D.2 Protocol of communication

### D.2.1 Overall presentation

DATEX II is a protocol for traffic and travel data information exchange between systems typically over the Internet. The Internet protocol suite is the set of communications protocols used for the Internet.

The Internet protocol suite classifies its methods and protocols into four hierarchical abstraction layers:

- The link layer that support the technology connected directly by hardware components;
- The internet layer facilitates the interconnection of local networks, the support for the Internet Protocol (IP) communication;
- The transport layer supports the Host-to-host communication, which provides a general application-agnostic framework to transmit data between hosts using protocols like the Transmission Control Protocol (TCP) and the User Datagram Protocol (UDP);
- The application layer is the highest level, which contains all protocols such as HTTP, FTP, TLS/SSL, etc., that support the data communications services. This layer handles application-based interaction on a process-to-process level between communicating Internet hosts.

The data exchange protocol has a strong request to use current technologies like Web services to support the implementation of the exchange features. This document identifies in each Internet protocol layer the existing standards and protocols that can be used to support each data exchange features and requirements. Each PSM standard should then describe how these protocols should be implemented.

The protocols used by this document are:

- At the link, Internet and transport layers, it uses the TCP/IP;
- At the application layer it will base its implementation over the use of HTTP protocol. Some requirements can be implemented at this level, like support for services (Web Services), security (TLS/SSL or WS-Security) or compression.

The following diagram the most important protocols and standards that can be used to address each data exchange feature:

[![Communication protocols and standards](<https://docs.datex2.eu/exchange-2026/images/image046.png>)](<https://docs.datex2.eu/exchange-2026/images/image046.png>)

Figure D.1 - Communication protocols and standards

### D.2.2 Web Services definition and options

Web Services provide standard means of interoperating between different software applications, running on a variety of platforms and/or frameworks.

Definition (W3C - Web Service architecture - [http://www.w3.org/TR/2004/NOTE-ws-arch-20040211/](<http://www.w3.org/TR/2004/NOTE-ws-arch-20040211/>)): “A Web Service is a software system designed to support interoperable machine-to-machine interaction over a network. It has an interface described in a machine-processable format (specifically WSDL). Other systems interact with the Web Service in a manner prescribed by its description using SOAP messages, typically conveyed using HTTP with an XML serialisation in conjunction with other Web-related standards.”

Web Services definitions offer several options. As an example the following table shows the options chosen by the European DATEX II protocol.

| Web service options | Decision |
| --- | --- |
| Discovery | Not dynamic: UDDI is not used; the Web Services are described in the corresponding data exchange specification which is the reference for development |
| Security | The security set-up has to be decided by each PSM by specific IBBs selection which are referred in [Annex N](<https://docs.datex2.eu/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/index.md>) In case of Web Services TLS, WS Security IBBs are primarily applicable, further IBBs could be also convenient base on use case and specific risk assessments, e.g. certificate pinning, provenance, etc. |

Table D.1 - Web service options

### D.2.3 Security

The methodology to assess all security requirements and a complete analysis of security features at platform independent model and implementation tools available as platform dependent model are described in [Annex L](<https://docs.datex2.eu/exchange-2026/annex/annex-l-cybersecurity-reference-architecture-model-and-building-blocks/index.md>), [Annex M](<https://docs.datex2.eu/exchange-2026/annex/annex-m-cybersecurity-architecture-repository-abstract-building-blocks/index.md>) and [Annex N](<https://docs.datex2.eu/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/index.md>).

### D.2.4 Compression

A data exchange system often deals with critical information about traffic and travel data, and the community that use the corresponding protocol expect that this protocol II is a reliable, robust platform that guarantees the exchange of the information independent of the amount of data. The transmission of traffic and travel data (ex. Measures or Elaborated Data) over XML can be in some cases very large, therefore it will take a lot of time or will spend a lot of bandwidth to deliver the information between a supplier and a client.

Using the HTTP protocol compression can help reduce the size of data on the transport. GZip is a standard and can be very easy to implement at the Application Layer of the Internet Protocol Suite by the Web Server supporting the HTTP protocol.

Definition (IETF - GZIP file format specification version 4.3 - [http://tools.ietf.org/html/rfc1952](<http://tools.ietf.org/html/rfc1952>)): “The purpose of this specification is to define a lossless compressed data format that:

- Is independent of CPU type, operating system, file system, and character set, and hence can be used for interchange;
- Can compress or decompress a data stream (as opposed to a randomly accessible file) to produce another data stream, using only an a priori bounded amount of intermediate storage, and hence can be used in data communications or similar structures such as Unix filters;
- Compresses data with efficiency comparable to the best currently available general-purpose compression methods, and in particular considerably better than the “compress” program;
- Can be implemented readily in a manner not covered by patents, and hence can be practiced freely;
- Is compatible with the file format produced by the current widely used "gzip" utility, in that conforming decompressors will be able to read data produced by the existing "gzip" compressor.”
