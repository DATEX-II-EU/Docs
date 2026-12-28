# Annex N ( informative ) Cybersecurity Architecture, Implementing Building Blocks Repository

## N.1 Introduction

The scope of the present annex is to list the available IBBs which can be implemented by specific technologies giving availability of features represented by the ABBs in Annex M.

This annex is considered informative but when implementing a specific IBB set the clauses are normative in the specific implementation based on the chosen IBBs. Specific IBBs are defined for the platform specific model so that for a specific implementation e.g. web services it will be decided which set of IBB are required so e.g. it could be described the implementation of a selected PIM FEP+EP, with IBB TLS, WS Security, Provenance as a possible implementation for a specific service in the chosen technology.

Nodes interoperability then relies on both choose of a specific PIM FEP+EP (e.g. Simple Push), implementing technology including the chosen IBBs (e.g. WS, with WS Security, Provenance, TLS)

## N.2 TLS IBB

Name: TLS IBB - TLSIBB

### Rationale

The TLS IBB specifies foundational components that are part of an overall privacy and security system. These are:

- Node Authentication
- Access Control
- Secure Communications

Successful implementation of TLS IBB also depends on the existence and support of:

- System Security Services
- Privacy and Security Governance.

**TLS IBB** enables communications participants to:

- Confirm that the server is indeed the authorized server system (default).
- Confirm that the client is indeed an authorized client (in case of mutual recognition of both certificates, mTLS) .

This enables the use of system or machine-level access controls that limit access to only authorized and authenticated machines. The local governance policies will determine whether machine level access control rules are used.

TLS IBB requires user **AccessControl**. User Access Control determines whether the user has access to information or system services. TLS IBB also requires that some form of user authentication be performed. It allows the system and deployment to choose an appropriate method, but all users shall be identified and authenticated. It uses these identities in the event audit log to identify users. It requires that access control use these identities (and other information) to determine what data and services are available to that user. Other system security services may also use the user identities.

Secure Communications are provided using TLS. TLS provides mutual authentication, reliable message transport and private communication through data encryption and integrity protections. Different forms of encryption can be negotiated to protect the data in transit. TLS IBB does not permit the negotiation of no encryption to accommodate sites that prefer to use a different form of protection.

TLS IBB does not restrict implementations and deployments to only use the TLS IBB specified methods. For interoperability reasons, TLS must be implemented and available to be configured. The RFC 9325 "Recommendations for Secure Use of Transport Layer Security (TLS) and Datagram Transport Layer Security (DTLS)" covers many configuration options. Deployments often follow these recommendations and make them part of their security policies. A deployment’s security analysis may lead to different choices. Therefore, it is important that implementations allow configuring different protocol versions, algorithms, etc., that SHALL not weaken the definition of this IBB and related standards. Following the definition of the rfc 9325, TLS versions prior of 1.2 SHALL NOT be negotiated, or evaluated on a risk-basis. In particular, the reader is pointed to the evaluation of known attacks of weak TLS implementations as pointed in rfc 7457.

Certificate validation is an essential part of the authentication of a TLS channel. Although essential checks are implemented by libraries, the reader should be familiar with the common provisions[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#15].

### Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| TLSIBB-1-T | The secure node SHALL provide secure access to data only through TLS |  |
| TLSIBB-2-T | The secure application SHALL provide secure interfaces to access data only through TLS. | Other access MAY exists (e.g., system administrators through either local or remote connection) |
| TLSIBB-3-T | The validity of all the certificates SHOULD be checked against a Certificate Revocation List (CRL) or via Online Certificate Status Protocol (OCSP) as indicated in the certificate |  |

### Similar IBB and Dependencies

#### Similar IBB

\[WS-IBB\]. This building block provides an alternative to TLS IBB for Web-Service communications, where the intermediary may change parts of a message in its way.

#### Dependencies

\[Certificate Pinning IBB\] to provide means to enforce out-of-band authentication of remote certificates exchanged during the establishment of a secure channel

Certificate Pinning IBB SHOULD be evaluated when designing the architecture. In fact, based on the pining, many decisions can be taken. As example:

- *TLS non mutually authenticated, and no certificate pin made by the client*. In this case an attacker can impersonate the server by obtaining a certificate from the CA. To mitigate this risk, when owning a certificate authority, a registration process procedure SHOULD be available. Instead, when using public certificate authorities (even eIDAS compliant), a certificate check over a certificate revocation list SHOULD be performed.
- *TLS mutually authenticated, and no certificate pin made by either the server or the client*. In this case, an attacker can impersonate either the server or the client using the same technique as in the previous scenario. Although mutual authentication (known also as mTLS) improves significantly the authentication and confidentiality of the communication channel, a policy governing certificate provisioning SHOULD be available and monitored. An example of such policy can be found in the Certificate Policy of the C-ITS Point of Contact[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#16]
- *TLS mutually authenticated with certificate pinning at both sides*. In this case the scenario in which the attacker can impersonate one of the protocol peers is increasing in complexity. On the other hand, using pinning also increases the administrative burden on managing certificates, thus a certificate renovation policy potentially assisted with automated tools SHOULD be available. Notably, in many Datex II scenarios, the endpoints are executed in a relatively fixed infrastructure, therefore this option is RECOMMENDED for static machine-to-machine communications.

Additional reasonings will be shown in the next sections.

### Technical Implementation

There are several versions of TLS. This building block use the versions 1.2 for legacy applications, and 1.3 as defined in rfc8446. Implementing TLS is complex[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#17], and a broken TLS implementation may lead to attacks with huge impact [^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#18]. TLS implementations are heavily dependent on off-the-shelf libraries. Ad-Hoc TLS implementations are discouraged, and they should be evaluated on a risk-basis.

TLS is a protocol aimed at protecting an exchange of a symmetric key to be used to provide confidentiality and integrity to a communication channel over TCP/IP sockets. Such exchange is governed by an initial part, called *handshake*, which use a key management scheme to protect the key derivation and exchange. The protocol (in its versions prior to 1.3) is shown in the picture below.

[![](<https://docs.datex2.eu/exchange-2026/images/image107.png>)](<https://docs.datex2.eu/exchange-2026/images/image107.png>)

As a prerequisite, a client and a server own a key pair each. Such keypair is a private key, named [![](<https://docs.datex2.eu/exchange-2026/images/image108.png>)](<https://docs.datex2.eu/exchange-2026/images/image108.png>), and a public key, named [![](<https://docs.datex2.eu/exchange-2026/images/image109.png>)](<https://docs.datex2.eu/exchange-2026/images/image109.png>). The private key is a secret and it is protected from read from other users. Java is protecting the keys by encrypting it in a file named *keystore*. Public keys are signed by a certification authority, who is wrapping a public key in a data structure named X.509, and adding attributes. Each actor in the TLS may have its own CA. In this example, we assume that [![](<https://docs.datex2.eu/exchange-2026/images/image110.png>)](<https://docs.datex2.eu/exchange-2026/images/image110.png>) is the certification authority serving the client and [![](<https://docs.datex2.eu/exchange-2026/images/image111.png>)](<https://docs.datex2.eu/exchange-2026/images/image111.png>) is the certification authority serving the server. Public keys and certification authorities’ certificates are public by definition. We assume that the client has access to the CA of the server and viceversa. In Java this means that the client is able to access a file, named *truststore* which contains at least [![](<https://docs.datex2.eu/exchange-2026/images/image111.png>)](<https://docs.datex2.eu/exchange-2026/images/image111.png>).

> [!NOTE]
>
> *key attributes will not be specified in this document, however for TLS protocol, at least TLS Web Server, and TLS Web Client ExtendedKeyUsage attributes SHALL be present.*

A client device starts the conversation in a TCP/IP socket by sending a first message, named **client hello.** The server receives the message and returns a **server hello** containing its certificate. The client, upon receiving the certificate, it starts its validation (e.g., checking if it is valid timewise, or if it has been revoked either using a Certificate Revocation List whose URL is defined inside a CA certificate’s Distribution Point, or using Online Certificate Status Protocol, OCSP, whose URL is defined in the CA certificate). If the client is able to find, in its truststore, the CA who issued the certificate, then the client is *authenticating* the server: the client is possessing a cryptographic means to be sure that the server is the one supposed to be, but not viceversa: the server does not have any proof that the client is a known one. In order to verify the authenticity of the client, the server issues a **client certificate request** message. If the client answers, the server performs the same checks against the client’s CA. If the certificate is valid, then the two endpoints are *mutually* authenticated[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#19]. Then, using the key material provided exchanged, a key is shared, and a test message is sent. If both parties agree on the end of the handshake, the connection is authenticated and encrypted.

The algorithm useds in the handshake are defined by a *ciphersuite*, which is negotiated during the hadshake. A ciphersuite is similar to this string: TLS\_RSA\_WITH\_AES\_128\_CBC\_SHA256. Underscores separate the arguments. In this example, the arguments are as follows:

- TLS: defines the protocol
- RSA: describes the formats of the key pair
- AES, 128: indicates that the key that will be created is AES at 128 bit
- CBC: indicates Cipher Block Chaining
- SHA256 is the hashing mechanism

The use of TLS is bound to best practices. The use of the recommendations in rfc9325 MUST be used. In particular, for TLS 1.2 implementations, the following ciphersuite are RECOMMENDED:

- TLS\_DHE\_RSA\_WITH\_AES\_128\_GCM\_SHA256
- TLS\_ECDHE\_RSA\_WITH\_AES\_256\_GCM\_SHA384
- TLS\_DHE\_ECDSA\_WITH\_AES\_128\_GCM\_SHA256
- TLS\_ECDHE\_ECDSA\_WITH\_AES\_256\_GCM\_SHA384

> [!NOTE]
>
> *RSA should be considered obsolete, and it will be removed soon. New implementation SHALL use EC scheme.*

Notably, in the case of using TLS 1.3, there are additional restrictions. TLS 1.3 reduces the list of supported cipher suites to only the following:

- TLS\_AES\_128\_GCM\_SHA256
- TLS\_AES\_256\_GCM\_SHA384
- TLS\_CHACHA20\_POLY1305\_SHA256

The first cipher suite (TLS\_AES\_128\_GCM\_SHA256) SHALL be supported (according to the dictates of the rfc 8446, Section 9). The protocol supports three basic key exchange modes, as follows.

- (EC)DHE (Diffie-Hellman over finite fields or elliptic curves)
- Pre-Shared Key Only
- Pre-Shared Key with (EC)DHE

The following text is obtained from Downling et al[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#20].

*From a cryptographic perspective, major design changes in TLS 1.3 compared to version 1.2 include: (19 encrypting some handshake messages with an intermediate session key, to provide confidentiality of handshake data such as the client certificate; (2) signing the entire handshake transcript for authentication; (3) including hashes of handshake messages in a variety of key calculations; (4) using different keys to encrypt handshake messages and application data; (5) deprecating a variety of cryptographic algorithms (including RSA key transport, finite-field Diffie-Hellman key exchange, SHA-1, RC4, CBC mode, MAC-then-encode-then-encrypt); (6) using modern authenticated encryption with associated data (AEAD) schemes for protecting application data; and (7) providing handshakes with fewer message flows to reduce latency.*

*There are two primary modes of the TLS 1.3 handshake protocol. One is the full, one round-trip time (1-RTT) handshake, which uses public-key certificates for server and (optionally) client authentication, and (elliptic curve) Diffie-Hellman ephemeral ((EC)DHE) key exchange, inspired by Krawczyk’s ‘SIGn-and-MAc’ (SIGMA) design \[72\]. Several session keys are established for a variety of purposes in this mode: to encrypt part of the handshake, to enable export of keying material to other applications, for session resumption, and of course to encrypt application data. This mode gets its name from the fact that application data can be sent from the client to the server with the handshake’s completion after a full round trip, meaning there is one round-trip time (1-RTT) until the first application message can be sent (not counting non-TLS networking operations such as DNS lookups or the TCP 3-way handshake).*

*The other primary mode of the TLS 1.3 handshake protocol is the resumption or pre-shared key (PSK) mode, in which authentication is based on a symmetric pre-shared key, with optional (EC)DHE key exchange for forward secrecy; this generalizes the abbreviated session resumption handshake from earlier versions of TLS. The PSK mode can optionally be augmented with a zero round-trip time (0-RTT) key establishment, allowing the client to send—along with its first TLS flow—application data encrypted under a key derived from the PSK.*

Although there are many examples of successful implementations of TLS 1.3, some early results[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#21] indicates eventual risks on 0-RTT and PSK modes. This IBB does not prescribe any further constraint on the use of TLS 1.3. However, if PSKs are used, an audited procedure for the exchange of the pre-share key SHALL be in place.

## N.3 Certificate Pinning IBB

Name: Certificate Pinning IBB - CPIBB

### Rationale

The establishment of secure communication channels is foundational for any message-based communication protocol. However, this is not always sufficient, as the semantics of a Datex II exchange may fall beyond the transmission layer, rising to the application. For instance, a message encoded in SOAP 1.2 may be sent by a *sender* to a *receiver*, but passing *n* different hops, everyone with TLS IBB. A relationship shall be established by the *sender* and *receiver*, which can’t be solely based on the mutual TLS handshake: trust should not be transitive.

The relationship is named *trust relationship* between two or more actors participating in an exchange or in a workflow. In case of TLS, for instance, basing the establishment of the secure channels only through DNS and PKI is exposing the system to attacks that have been seen in the history since years[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#22]. For instance, in TLS IBB it is shown that the endpoint, in order to have a successful handshake, shall validate the certificate as issued by a trust anchor present in its local truststore, and check for its validity either through OCSP or CRL. However, if revocation is active, both methods can be defeated in a hostile environment. Moreover, anyone with a valid certificate in the network, can be a man-in-the-middle even for a mutual TLS connection (it will be shown in the exploitation suggestions section).

When performing authentication on the application layer, establishing trust is more cumbersome. In fact, a signed token (see JWTIBB, or SAMLIBB) or a signed SOAP Body contain the certificate that has been used to sign along with the message. If the certificate (or the key) is not trusted, anyone can forge the signature or the token, bypassing the access control. Notably, we are under the assumption that the attacker is a valid user in the network (see Annex I). Such attacks, in SOAP, are known as XML Signature Wrapping (XSW)[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#23].

In 2011 the Chrome Web Browser has been able to detect the DigiNotar compromise which uncovered suspected interception in Iran[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#24]. A fake website has been used to steal hundreds of passwords of Iranian citizens by using a compromised certificate of the CA. In the ENISA report, it is suggested that "Additional protection could be offered by techniques like CA pinning, whereby the website specifies, on the first visit, which CA it uses".

Thus, establishing trust is foundational to any message exchange, in particular to mobile applications. Certificate Pinning is the process of associating a host with their *expected* X.509 certificate or public key. Pinning leverages knowledge of the pre-existing relationship between the two principals, and the pin is established usually by using an out-of-band channel (i.e., a different channel).

There are some limitations to certificate pinning, that hinders its deployment:

- It does not work when there are TLS Inspection proxies;
- It requires complex processes to distribute the keys: when a pinned certificate is revoked, all the pinners shall have the updated version;
- If the pinned certificate is hardcoded (e.g., into a static string), a library injection or memory manipulation may bypass the pin.

There are many methods and values to pin. For instance, the entire certificate, the subjectPublicKeyInfo, are examples. Standards exists, such as Certificate Transparency (CT) (see rfc9162), but manual method should also be considered. CT is available only for publicly trusted CA, and thus in private environments, other means should exist[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#25].

The out-of-band channel for distributing the keys plays an important role, and it is foundational to pin. Usually, a formal process should be in place to distribute the certificates. Manual distribution is typically used. It is worth noting that the storage of the pinned certificate is important. Having said that hardcoding the values to pin is discouraged, certificates usually go in the local truststore (in case of Java), or a Hardware Security Module. In cloud environments, it is mandatory to use a Bring Your Own Key (BYOK) model, in which the pinset (the set of certificates to pin) is stored in a secure vault of the cloud provider and accessible only to the user. Notably some SaaS models do not allow yet BYOK.

When implementing mobile applications, certificate pinning is of utmost importance[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#26]. Insecure communication is ranked 3<sup>rd</sup> in the Top 10 Mobile Risks. In fact, "when designing a mobile application, data is commonly exchanged in a client-server fashion. When the solution transmits its data, it must traverse the mobile device’s carrier network and the internet. Threat agents might exploit vulnerabilities to intercept sensitive data while it’s traveling across the wire. In particular, an adversary that share your local network (compromised or monitored Wi-Fi), Carrier or network devices (routers, cell towers, proxy’s), or malware on the mobile device". In the Wi-Fi case, the exploitability is easy. To avoid Insecure Communication, certificate pinning is required. MITRE[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#27] defines certificate pinning as defense D3-CP, and it is suggested to harden the secure communication, by having a *local copy* of the certificate being sent by the server (or by the client, in case of either mutual TLS IBB or message signature WS-IBB or JWT-IBB).

Amongst the vulnerabilities, certificate pinning solves weakness CWE-296, *Improper Following of a Certificate’s Chain of Trust,* CWE-295, *Improper Certificate Validation,* CWE-298, *Improper Validation of Certificate Expiration*, and CWE-299, *Improper Check for Certificate Revocation.*

In the information chain from the originator up to the final destination, several intermediaries may participate in the information exchange. In the cases where the information related to the Information Manager and the intermediaries should be supplied, the message should contain all references to the DATEX II nodes which should be referred to the pinned certificate.

### Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| CPIBB-1-T | The certificate to pin SHALL be placed in a local trust file (e.g., the Java truststore) or in an HSM. Hardcoded pin means SHALL NOT be used (e.g., hardcoding the certificate in a constant) |  |
| CPIBB-2-T | If cloud environment is used, the pinset (the set of certificates to pin) SHOULD be placed in a storage where only authorized personnel can have write permissions |  |
| CPIBB-3-T | If a public CA is used, the CA SHALL implement Certificate Transparency |  |
| CPIBB-4-T | When implementing a mobile application to access remote resources, certificate pinning SHOULD be used. |  |
| CPIBB-5-T | All the relevant properties of the certificate and its chain SHALL be fully validated before the certificate is pinned. |  |
| CPIBB-6-T | The DATEX II field InternationalIdentifier SHOULD be checked and related to the pinned certificate associated to the relevant endpoints | Applies only if the InternationalIdentifier or NationalIdentifier are present |

### Similar IBB and Dependencies

Potentially, all ABBs and IBBs that make use of a certificate may have a dependency on CPIBB.

- \[Data Provenance ABB\]. Each provenance document is digitally signed. To authenticate the signer, a form of pinning should be performed.
- \[Non-Repudiation ABB\]. Each nonrepudiation token is digitally signed. In hostile environments, a form of pinning should be performed, to authenticate the relying party.
- \[Data Integrity ABB\]. This building block is aimed at providing digital signature. In cases where the signature event is performed in non-controlled environments, potentially hostile, a form of pinning should be performed.
- \[Data Confidentiality ABB\]. If the encryption is performed over a signature (Sign-Before-Encrypt), to authenticate the signed part, a form of pinning should be performed.
- \[Authorization ABB\]. When presenting a token (see JWT-IBB or SAML-IBB) the pinning of the certificate sent along the signature data structure in the message SHALL be performed. Additional provisioning such as SAML Subject Confirmation Methods may be further profiled.
- \[Web Service Security IBB\]. This building block should use certificate pinning to avoid such attacks as XML Signature Wrapping. Exploitation will be shown in the IBB.
- \[TLS IBB\]. This building block should use certificate pinning to establish secure, and mutually authenticated channels.
- \[Digital Signature IBB\] Authentication of digital signatures may be performed by pinning the signing certificate.
- \[JWT IBB\] Similarly to WS-IBB, the signing key material should be pinned to avoid that any valid user in the network may forge a valid JWT.

## N.4 Web Service Security IBB

Name: Web Service Security IBB - WSS-IBB

### Rationale

This building block defines the interoperability measures that web services implementation should follow. In particular, this building block, defines a profile for SOAP 1.2 Web Service Security[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#28] following the Web Service Basic Security Profile, WS-I BSP[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#29], and defines, in particular:

- How to **sign** parts of a SOAP Envelope
- How to **encrypt** parts of a SOAP Envelope
- How to **sign-then-encrypt** parts of a SOAP Envelope
- How to add a **timestamp** to an envelope
- How to add a **SAML Assertion** to an envelope

Although SOAP is a well-known protocol, interoperability problems may arise, even when a WS-SecurityPolicy[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#30] is attached to the WSDL definition of the web service. This is potentially due to different interpretation of the WS-Security specifications, meaning that it contains options that has to be profiled[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#31]. WS-Security is composed by a main specification (WSS CORE) and additional profiles. In SOAP, web service messages have been designed to be manipulated in their way. Being based on XML, SOAP messages are strongly typed, with a syntactic structure of a tree. WSS enables the signature, encryption, of every subtree with different keys allowing, for instance, to have a message sent by *A*, to *C,* delivered via *B* (where *A, B,* and *C* are *Actors*). Each actor may have access to parts that it is entitled to do so, realising such as cases as:

- *A,* sends a message with information for *C*, that *B* is not entitled to access, but with some routing data only for *B*.
- *A,* sends a message to *C*, but in order to achieve an agreement, also *B* shall have read and understood the message. Thus, *A,* can sign parts of the message, *B* can sign others, and therefore *C* may authenticate both parts.

This flexibility comes with a cost. In fact, SOAP messages are prone to many types of attacks[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#32], example:

- XML Signature Wrapping, an attack to the structure of the XML. In the picture it is shown that the attacker injects a body signed with a valid signature

[![Picture from J. Somorowski et al, All your clouds belog to us - Security Analysis of Cloud Management Interfaces, In Proceeding of the ACM Cloud Computing Security Workshop (CCSW), 2011](<https://docs.datex2.eu/exchange-2026/images/image112.png>)](<https://docs.datex2.eu/exchange-2026/images/image112.png>)

Figure 16 - Picture from J. Somorowski et al, All your clouds belog to us - Security Analysis of Cloud Management Interfaces, In Proceeding of the ACM Cloud Computing Security Workshop (CCSW), 2011

- SAML Rewrite Attack[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#33], again an attack to the structure of the SOAP envelope, where a valid SAML assertion is signed by the attacker and replaced in the SOAP envelope.

For these reasons, this IBB aims at identifying a profile for WSS which is aligned with the CEF building block for eDelivery[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#34], while keeping enough flexibility for the different use cases that may arise.

When dealing with SAML assertions, this IBB do not prescribe any means to obtain it.

This specification is built upon Web Service Security SOAP Message Security and Web Service Security X.509 Certificate Token Profile.

### Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| WSIBB-1-T | The SOAP Envelope SHALL remain a valid SOAP envelope even after encryption or signature: methods other than those defined by the WS-Security are not allowed. |  |
| WSIBB-2-T | The elements in the security header of the SOAP envelope SHALL be ordered in the way the clients are able to process it |  |
| WSIBB-3-T | The SOAP Envelope SHOULD contain a Timestamp element containing just exactly one Created and one Expired element. The timestamp SHOULD be signed | The timestamp may not be signed in case an envelope is to be re-sent after caching, and thus just the timestamp could be changed. This introduce the risk of manipulation of the message that SHALL be evaluated. |
| WSIBB-4-T | The SOAP Header, after applying this building block, SHALL be compliant with the WSI-BSP v1.1 |  |
| WSIBB-5-T | When using SAML as token in the header, the OWASP Cheat Sheet[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#35] SHALL be considered. When relying on digital signature, out-of-band channels for schema, keys, and certificates SHALL be used. |  |
| WSIBB-6-T | The HashFunction SHALL be set to [http://www.w3.org/2001/04/xmlenc\#sha256](<http://www.w3.org/2001/04/xmlenc#sha256>), while the Signature algorithm SHALL be set to [http://www.w3.org/2001/04/xmldsig-more\#rsa-sha256](<http://www.w3.org/2001/04/xmldsig-more#rsa-sha256>). | Applies only if the InternationalIdentifier or NationalIdentifier are present |
| WSIBB-7-T | A Schema Validation SHALL be performed every time a new incoming message is received |  |

Table 11

### Similar IBB and Dependencies

- CPIBB - certificate pinning is RECOMMENDED every time a signature should be checked (e.g., in case of using XML Signature or SAML assertions)
- CTIBB - Consistent time is REQUIRED.
- TLSIBB - Transport Layer Security should be used between the hops[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#36]

### Technical Implementation

The WSS defines a way how security tokens must be used within a SOAP Envelope.

```
<soap:Envelope>
  <soap:Header>
    <wsse:Security>
      <wsse:BinarySecurityToken>ASDAHGSDKAJGSD
```

And it uses XML Signature as underlying standard.

```
<Signature ID?>
  <SignedInfo>
    <CanonicalizationMethod/>
    <SignatureMethod/>
    (<Reference URI? >
      (<Transforms>)?
      <DigestMethod>
      <DigestValue>
     </Reference>)+
   </SignedInfo>
   <SignatureValue>
   (<KeyInfo>)?
(<Object ID?>)*
</Signature>
```

The signature data structure is composed by several parts which enable the deterministic verification process in two successive steps:

- Step 1, *reference validation*: the SignedInfo element is put in its canonical form using the algorithm specified in the CanonicalizationMethod. Then, for each Reference element, the referenced data object is retrieved, and the digest value is computed and compared with the DigestValue under the Reference element. If this reference validation succeeds then the signature validation is executed, otherwise it generates an error message.
- Step 2, *signature valiation*: the keying information is retrieved under the KeyInfo element who points to an external source, and the signature method used is defined under the SignatureMethod element. These two elements are then used to validate the SignedValue element.

When applying this algorithm to SOAP, the processing rules can be sketched as follows. The receiver:

- Obtain the security header.
- Obtain the WS-Security header.
- Check the SignedInfo value.
- Resolve the references in the whole SOAP tree.
- Check the validity of the Signature as above.

An XML Rewrite Attack can be as follows. The client sends the following message.

```
<soap:Envelope>
  <soap:Header>
    <wsse:Security>
      <ds:Signature>
        <ds:SignedInfo>
          <ds:Reference URI=#1/>
          <ds:Reference URI=#2/>
        </ds:SignedInfo>
        <ds:SignatureValue>
          ASDGKSDFATRBU
  <soap:Body ID="#1">
    <tns:TransferMoney From="savings" To="massi"/>
    <tns:TAN>12345</tns:TAN>
```

In this message, a signed SOAP body is referenced by URI \#1, and it is supposed to transfer money from the "savings" account to the "massi", legitimate, account, with the TAN number.

Under the Dolev-Yao assumption, an attacker can be a MITM as in CPIBB and manipulate the message as follows.

```
<soap:Envelope>
 <soap:Header>
  <wsse:Security>
   <ds:Signature>
    <ds:SignedInfo>
     <ds:Reference URI=#1/>
     <ds:Reference URI=#2/>
    </ds:SignedInfo>
    <ds:SignatureValue>
     ASDGKSDFATRBU
     <attacker:BogusHeader>
      <soap:Body ID="#1">
       <tns:TransferMoney To="massi"/>
       <tns:TAN>12345</tns:TAN>
     </attacker:BogusHeader>
 </soap:Header>
 <soap:Body>
  <tns:TransferMoney From="savings"To="attacker_account"/>
  <tns:TAN>12345</tns:TAN>
```

In this example, the attacker wraps the original body into a BogusHeader, and adds its own one, that transfers the data to the attacker account. If the algorithm is implemented according to the specifications, this message is considered valid, as the wrapping do not change the signature. In fact, the vulnerability is due to the fact that Signed object is referenced by an indirection from the Reference element of the signature. This indirect reference gives no information about the actual location of the signed element.

To avoid such problems, it is imperative that the schema of the message is checked in advance. Thus, the implementation of WSIBB-2-T shall be composed as follows:

- Underlying protocol: HTTPS

  - SOAP Envelope

    - SOAP Header

      - (Eventual eb:Messaging, in case of using CEF eDelivery)
      - wsse:Security

        - SAML Assertion (or empty)
        - Signature (or empty)
        - Encryption (or empty)
        - Timestamp
    - SOAP Body

The referenced element SHALL NOT be referenced using a flat linked list, but the entire XML tree SHALL be traversed.

#### Implementation of Message Signature with a Timestamp

When implementing the signature of a message, the following requirement SHALL apply.

- The Canonicalization algorithm SHALL be [http://www.w3.org/2001/10/xml-exc-c14n\#](<http://www.w3.org/2001/10/xml-exc-c14n>)
- The Signature method SHALL be [http://www.w3.org/2001/04/xmldsig-more\#rsa-sha256](<http://www.w3.org/2001/04/xmldsig-more#rsa-sha256>)
- The Digest method SHALL be [http://www.w3.org/2001/04/xmlenc\#sha256](<http://www.w3.org/2001/04/xmlenc#sha256>)
- The KeyInfo material SHOULD contain a Security Token Reference. X509Data MAY be used. The content of X509Data MAY BE an issuer and serial number, or the X509Certificate list, ordered from the leaf to the root. All these elements are defined in the xmlns:ds namespace.
- The signed element SHOULD BE the Soap Body

The following is an excerpt from a signed message, using SOAP 1.2, which is, *mutatis mutandis*, similar to SOAP 1.1.

```
<env:Envelope xmlns:env="http://www.w3.org/2003/05/soap-envelope">
  <env:Header>
    <wsse:Security xmlns:wsse="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd" xmlns:wsu="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-utility-1.0.xsd" env:mustUnderstand="true">
      <ds:Signature xmlns:ds="http://www.w3.org/2000/09/xmldsig#" Id="SIG-f1bba883-d71e-4d9c-b5b7-5bfbb6ea57be">
        <ds:SignedInfo>
          <ds:CanonicalizationMethod Algorithm="http://www.w3.org/2001/10/xml-exc-c14n#">
            <ec:InclusiveNamespaces xmlns:ec="http://www.w3.org/2001/10/xml-exc-c14n#" PrefixList="env"/>
          </ds:CanonicalizationMethod>
          <ds:SignatureMethod Algorithm="http://www.w3.org/2001/04/xmldsig-more#rsa-sha256"/>
          <ds:Reference URI="#id-765320ef-6b29-4523-82fa-9dfb75907be2">
            <ds:Transforms>
              <ds:Transform Algorithm="http://www.w3.org/2001/10/xml-exc-c14n#"/>
            </ds:Transforms>
            <ds:DigestMethod Algorithm="http://www.w3.org/2001/04/xmlenc#sha256"/>
            <ds:DigestValue>FL30TAE5uZVgqQ/wyEgs7qLVOisnsA5hgmQ6k1Io9Jk=</ds:DigestValue>
          </ds:Reference>
        </ds:SignedInfo>
        <ds:SignatureValue>EC8qFkG1U+uLO4sqT6gZ+J4huPORCERTTT/bsrKcLZV8i4iGcSXLoGZpS7kAOdzgayfeUR674PPl&#13;
QiFrxENTwEFfg2I/LiBZVTeAX35H+3ZuwycBFopx0TPp1Kc2K6sZq/00FlU1KUrR+yRgdIAZCmxJ&#13;
fqcryCQiZChjcBpeTe/Px9dDVrGk/YAAl78pRDhNrR6HAaeCjKV7IEUcixS5vSKSOWVRPSOiYDGG&#13;
Vw8UR6UVVnxkBqYtU8cpBIYc8k+S7GTou5HN+5d1oIIMoZ0xccree87D8CvNekuyZfWtBDlJpMvJ&#13;
9wLUld56kncry1xzsuJ7ArplLgog0hHEIjgw6g==</ds:SignatureValue>
        <ds:KeyInfo Id="KI-fd0f753e-9d4a-47c4-98e3-685e9a4f81e4">
          <wsse:SecurityTokenReference wsu:Id="STR-2bef508d-907a-4772-9b8f-df97ea790456">
            <ds:X509Data>
              <ds:X509IssuerSerial>
                <ds:X509IssuerName>1.2.840.113549.1.9.1=#16136d6d617369406175746f7374726164652e6974,CN=NAPCORE DEMO CA,OU=Direzione IT,O=Autostrade Per L'Italia,L=Florence,ST=Italy,C=IT</ds:X509IssuerName>
                <ds:X509SerialNumber>1</ds:X509SerialNumber>
              </ds:X509IssuerSerial>
            </ds:X509Data>
          </wsse:SecurityTokenReference>
        </ds:KeyInfo>
      </ds:Signature>
      <wsu:Timestamp wsu:Id="TS-bb470ff9-e35b-40eb-8be5-e73581852ead">
        <wsu:Created>2024-03-06T15:51:27.380Z</wsu:Created>
        <wsu:Expires>2024-03-06T15:56:27.380Z</wsu:Expires>
      </wsu:Timestamp>
    </wsse:Security>
  </env:Header>
  <env:Body xmlns:wsu="http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-utility-1.0.xsd" wsu:Id="id-765320ef-6b29-4523-82fa-9dfb75907be2">
    <d2:payload xmlns:com="http://datex2.eu/schema/3/common" xmlns:d2="http://datex2.eu/schema/3/d2Payload" xmlns:dlm="http://datex2.eu/schema/3/laneManagement" xmlns:loc="http://datex2.eu/schema/3/locationReferencing" xmlns:tro="http://datex2.eu/schema/3/trafficRegulation" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" lang="en-US" modelBaseVersion="3" xsi:schemaLocation="http://datex2.eu/schema/3/d2Payload DATEXII_3_D2Payload.xsd" xsi:type="dlm:LaneManagementPublication">
      <com:publicationTime>2006-05-04T18:13:51.0</com:publicationTime>
      <com:publicationCreator>
        <com:country>it</com:country>
        <com:nationalIdentifier>IT403</com:nationalIdentifier>
      </com:publicationCreator>
      <dlm:laneManagementSettingDescription xsi:type="dlm:LaneManagementSetting">
```

## N.5 Provenance Data Sharing IBB

Name: Provenance Data Sharing IBB - PDSIBB

### Rationale

To enable provenance tracking for data, this IBB will provide a provenance *template* which will be used to track a generic data manipulation and transfer across several actors (named Data Sources) and the destination[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#37].

This IBB defines an XML Template based on W3C PROV[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#38] and a set of actions to be tracked. The activities tracked defined by this IBB are as follows:

- ex:CREATE, the creation of data
- ex:MODIFIED, the modification of data

The following agent types are defined.

1. a sensor on the road, unattended
2. a secure application (according with NAABB)
3. a secure node (according with NAABB)
4. a NAP

It is assumed that all data is signed according with DSABB. For this reason, the data provenance of the exchange between subsequent hops is not tracked. Note that the digital signature form of the document (e.g., with its canonicalization) is considered to be the *canonical form* of the data.

The following table defines the provenance template for the ex:CREATE action.

| Provenance Element | Optionality | Usage Convention |
| --- | --- | --- |
| Version | R | It is the integer "1" indicating this IBB |
| UUID | R | An Unique Universal ID encoded as per rfc 4122 |
| entity | R | *It contains the data about the entity that is involved in the action.* |
| ↳ @id | R | It contains the string "thedata" |
| ↳ label | R | It contains the human readable information about the provenance data being tracked, e.g., Situation Publication, |
| ↳ location | R | It contains the location, human readable, where the data has been tracked by the action |
| ↳ type | R | It contains the fixed string "XML" |
| ↳ value | R | It contains the SHA256 hash of the data, put in its canonical form |
| activity | R | *It contains the information about the activity being done* |
| ↳ @id | R | It contains the string "theobjectcreation" |
| ↳ type | R | It contains the string ex:CREATE |
| agent | R | *It contains the information about the agents that created the data* |
| ↳ @id | R | It contains the string "agentidentifier" |
| ↳ type | R | It contains the type of agent who performed the activity. It can be an integer between 1 and 4. |
| ↳ agentcertificate | O | For agent types 2-4, it contains the full certificate chain identifying the agent |
| ↳ ↳ KeyInfo | R | It contains the x509 data required to identify the agent |
| ↳ ↳ ↳ X509Data | R | It contains the certificates as a list (Maximum 6 elements) containing the leaf cert first |
| ↳ ↳ ↳ ↳ X509Certificate | R | The PEMformat of the x509 certificate identifying the agent |
| wasGeneratedBy | R | *It contains the information about the relation wasGeneratedBy. Its semantics is to identify the agent that did the activity, when* |
| ↳ entity | R | The link to the entity id |
| ↳ ↳ @Id | R | The string "thedata" |
| ↳ activity |  |  |
| ↳ ↳ @Id | R | The string "theobjectcreation" |
| ↳ time | R | The date when the relation has took place in ISO 8601 |
| wasAssociatedWith | R | *It contains the information that associates the activity to the agent* |
| ↳ activity | R | It contains the string "theobjectcreation" |
| ↳ agent | R | It contains the string "agentidentifier" |
| wasAttributedTo | R | *It contains the information that associates the entity to the agent* |
| ↳ agent | R | It contains the string "agentidentifier" |
| ↳ entity | R | It contains the string "thedata" |

Table 12 - Definition of provenance for the CREATE activity

Similarly, the ex:MODIFIED activity tracks the change to a previous format performed to data. The provenance template tracks the activity in the following format.

| Provenance Element | Optionality | Usage Convention |
| --- | --- | --- |
| Version | R | It is the integer "1" indicating this IBB |
| UUID | R | An Unique Universal ID encoded as per rfc 4122 |
| entity | R | *It contains the data about the entity that is involved in the action. This is the original data* |
| ↳ @id | R | It contains the string "thedata" |
| ↳ label | R | It contains the human readable information about the provenance data being tracked, e.g., Situation Publication, |
| ↳ location | R | It contains the location, human readable, where the data has been tracked by the action |
| ↳ type | R | It contains the fixed string "XML" |
| ↳ value | R | It contains the SHA256 hash of the data, put in its canonical form |
| entity | R | *It contains the data about the entity that is involved in the action. This is the modified data.* |
| ↳ @id | R | It contains the string "themodifieddata" |
| ↳ label | R | It contains the human readable information about the provenance data being tracked, e.g., Situation Publication, |
| ↳ location | R | It contains the location, human readable, where the data has been tracked by the action |
| ↳ type | R | It contains the fixed string "XML" |
| ↳ value | R | It contains the SHA256 hash of the modified data, put in its canonical form |
| activity | R | *It contains the information about the activity being done* |
| ↳ @id | R | It contains the string "theobjectmodification" |
| ↳ type | R | It contains the string ex:MODIFIED |
| agent | R | *It contains the information about the agents modified the data* |
| ↳ @id | R | It contains the string "agentidentifier" |
| ↳ type | R | It contains the type of agent who performed the activity. It can be an integer between 1 and 4. |
| ↳ agentcertificate | O | For agent types 2-4, it contains the full certificate chain identifying the agent |
| ↳ ↳ KeyInfo | R | It contains the x509 data required to identify the agent |
| ↳ ↳ ↳ X509Data | R | It contains the certificates as a list (Maximum 6 elements) containing the leaf cert first |
| ↳ ↳ ↳ ↳ X509Certificate | R | The PEMformat of the x509 certificate identifying the agent |
| wasGeneratedBy | R | *It contains the information about the relation wasGeneratedBy. Its semantics is to identify the agent that did the activity, when* |
| ↳ entity | R | The link to the entity id |
| ↳ ↳ @Id | R | The string "thedata" |
| ↳ activity |  |  |
| ↳ ↳ @Id | R | The string "theobjectmodification" |
| ↳ time | R | The date when the relation has took place in ISO 8601 |
| wasAssociatedWith | R | *It contains the information that associates the activity to the agent* |
| ↳ activity | R | It contains the string "theobjectmodification" |
| ↳ agent | R | It contains the string "agentidentifier" |
| used | R | *It contains the information of the data that has been used to create the new data* |
| ↳ agent | R | It contains the string "theobjectmodification" |
| ↳ entity | R | It contains the string "thedata" |
| wasDerivedFrom | R | *It contains the information about the fact that the modified data is coming from the original data* |
| ↳ generatedEntity | R | It contains the string "themodifieddata" |
| ↳ usedEntity | R | It contains the string "thedata" |

Table 13 - Definition of provenance for the MODIFIED activity

Query lookup through the provenance documents, is done over the document/entity/value values, as shown in the following picture.

[![](<https://docs.datex2.eu/exchange-2026/images/image113.png>)](<https://docs.datex2.eu/exchange-2026/images/image113.png>)

In the picture, data is created, signed, and the signature value is MIIASDF. The provenance record is persisted with the relevant agent. Data is then manipulated, and it is recorded both old signature value, and the new one. From now on, the provenance documents form a linked list.

### The provenance service

The provenance documents can be either shared along the data or can be persisted in database and then shared through services. This IBB specifies an endpoint to be used to centrally store ex:CREATE and ex:MODIFIED provenance records.

The service SHALL be available as the endpoint https://\<fqdn\>/provenance/ and it is contacted through GET and POST, and it SHALL implement the NODEABB with no certificate pinning and no mutual TLS.

The search parameters are the following (using HTTP GET):

| Name | Type | Description | Example |
| --- | --- | --- | --- |
| entity.hash | string | The hash of the provenance record of the current item (e.g., the value of prov/entity/value) | `entity.hash=MIIASDF` |
| entity1.hash | string | The hash of the provenance record of the modified item | `entity1.hash=RYTAA` |
| recursive | boolean | Specify whether to return all the values of the linked list up to the root (e.g., the ex:CREATE event) | `recursive=true` |
| agent-type | integer | Returns all the documents for a given agent type | `agent-type=1` |
| agent-sdn | string | Returns all the documents for a given Agent Subject Distinguished Name in its leaf certificate | `agent-sdn=CN%20%3D%20datex2` |

The request/response protocol SHALL be defined according to the following tables, differentiated for the provenance transaction. For the ex:CREATE, the client SHALL send the following data, in JSON format to the base endpoint . Notably, it SHALL be a HTTP POST with the value Content-Type: application/json.

| Name | Type | Description | Example |
| --- | --- | --- | --- |
| entity.label | string | The human readable value that will be recorded as prov/entity/label | `entity.label="Situation Publication"` |
| entity.location | string | The human readable value that will be recorded as prov/entity/location | `entity.location="Italian CCISS"` |
| entity.value | string | Specify the hash of the provenance document, that will be recorded as prov/entity/value | `entity.value="RYTAA"` |
| agent.type | integer | Contains the type of the agent that will be recorded as prov/agent/type | `agent.type=1` |
| agent.certificate | Array of strings | Contains all the certificates that will be recorded in prov/agent/certificate | `agent-sdn=CN%20%3D%20datex2` |

The following is an example.

```
{
   "entity.label":"Situation Publication",
   "entity.location":"Italian NAP, CCISS",
   "entity.value":"RYTAA",
   "agent.type":2,
   "agent.certificate":[
      "LeafCert",
      "MiddleCert",
      "TrustAnchor"
   ]
}
```

Similarly, the ex:MODIFIED will contain the additional entity, as per the following table.

| Name | Type | Description | Example |
| --- | --- | --- | --- |
| entity.label | string | The human readable value that will be recorded as prov/entity/label | `entity.label="Situation Publication"` |
| entity.location | string | The human readable value that will be recorded as prov/entity/location | `entity.location="Italian CCISS"` |
| entity.value | string | Specify the hash of the provenance document, that will be recorded as prov/entity/value | `entity.value="RYTAA"` |
| entity1.label | string | The human readable value that will be recorded as prov/entity1/label | `entity1.label="Situation Publication"` |
| entity1.location | string | The human readable value that will be recorded as prov/entity1/location | `entity1.location="Italian CCISS"` |
| entity1.value | string | Specify the hash of the provenance document, that will be recorded as prov/entity1/value | `entity1.value="MIIASDF"` |
| agent.type | integer | Contains the type of the agent that will be recorded as prov/agent/type | `agent.type=1` |
| agent.certificate | Array of strings | Contains all the certificates that will be recorded in prov/agent/certificate | `agent-sdn=CN%20%3D%20datex2` |

The following code is an example.

```
{
   "entity.label":"Situation Publication",
   "entity.location":"Italian NAP, CCISS",
   "entity.value":"RYTAA",

   "entity1.label":"Situation Publication",
   "entity1.location":"German NAP, Mobilithek",
   "entity1.value":"MIIASDF",
   "agent.type":2,
   "agent.certificate":[
      "LeafCert",
      "MiddleCert",
      "TrustAnchor"
   ]
}
```

For the ex:MODIFIED, the client SHALL send the following data, in JSON format to the base endpoint https://\<fqdn\>/provenance/modified. Notably, it SHALL be a HTTP POST with the value Content-Type: application/json.

The server SHALL respond with HTTP 200 in case of successful operation, while it shall return the corresponding HTTP value in case of errors.

### Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| PDS-IBB-1 | If an ex:MODIFIED action is requested, the service SHALL check for the existence of a provenance record ex:MODIFIED or ex:CREATE with the value, otherwise it shall return HTTP 405. |  |
| PDS-IBB-2 | The provenance service SHOULD authorize the access to the subcontext of the base url, using TLSIBB or JWTIBB. | Contractual agreements and local context may override this value |

### Similar IBB and Dependencies

Provenance can be implemented also by using Evidence. See NRABB.

### Known Use

N/A. Known use will be described in future versions of this document.

### Technical Implementation

This is an example XML for the specification defined in Table 12. The schema can be obtained from W3[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#39].

```
<?xml version="1.0" encoding="UTF-8"?>
<prov:document xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"   xsi:schemaLocation="http://www.w3.org/ns/prov# http://www.w3.org/ns/prov.xsd"   xmlns:ex="urn:d2:security:provenance"   xmlns:prov="http://www.w3.org/ns/prov#">
  <ex:version>1</ex:version>
  <ex:uuid>urn:uuid:…</ex:uuid>
  <prov:entity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:id="thedata">
    <prov:label>Data (e.g. SituationPublication)</prov:label>
    <prov:location>ITALY_NAP</prov:location>
    <prov:type>XML</prov:type>
    <prov:value>S52fkpF2rCEArSuwqyDA9tVjawUdrkGzbNQLaa7xJfA=</prov:value>
     </prov:entity>
  <prov:activity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:id="theobjectcreation">
    <prov:type>ex:CREATE</prov:type>
  </prov:activity>
  <prov:agent xmlns:ns1="http://www.w3.org/ns/prov#" ns1:id="agentidentifier">
    <prov:type>1.2.3.4</prov:type>
    <ex:agentcertificate>
      <ds:KeyInfo>
        <ds:X509Data>
          <!--Signer cert, issuer CN=arbolCA,OU=FVT,O=IBM,C=US, serial 4-->
          <X509Certificate>MIICXTCCA..</X509Certificate>
          <!-- Intermediate cert subject CN=arbolCA,OU=FVT,O=IBM,C=US                    issuer CN=tootiseCA,OU=FVT,O=Bridgepoint,C=US -->
          <X509Certificate>MIICPzCCA...</X509Certificate>
          <!-- Root cert subject CN=tootiseCA,OU=FVT,O=Bridgepoint,C=US -->
          <X509Certificate>MIICSTCCA...</X509Certificate>
        </ds:X509Data>
      </ds:KeyInfo>
    </ex:agentcertificate>
  </prov:agent>
  <prov:wasGeneratedBy>
    <prov:entity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="theobject"/>
    <prov:activity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="theobjectcreation"/>
    <prov:time>2023-11-10T12:15:55.028Z</prov:time>
  </prov:wasGeneratedBy>
  <prov:wasAssociatedWith>
    <prov:activity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="theobjectcreation"/>
    <prov:agent xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="agentidentifier"/>
  </prov:wasAssociatedWith>
  <prov:wasAttributedTo>
    <prov:entity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="theobject"/>
    <prov:agent xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="agentidentifier"/>
  </prov:wasAttributedTo>
</prov:document>
```

Similarly, the following is an example of XML for the ex:MODIFIED provenance data.

```
<?xml version="1.0" encoding="UTF-8"?>
<prov:document xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"   xsi:schemaLocation="http://www.w3.org/ns/prov# http://www.w3.org/ns/prov.xsd"   xmlns:ex="urn:d2:security:provenance"   xmlns:prov="http://www.w3.org/ns/prov#">
  <ex:version>1</ex:version>
  <ex:uuid>urn:uuid:…</ex:uuid>
  <prov:entity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:id="thedata">
    <prov:label>Data (e.g. SituationPublication)</prov:label>
    <prov:location>ITALY_NAP</prov:location>
    <prov:type>XML</prov:type>
    <prov:value>S52fkpF2rCEArSuwqyDA9tVjawUdrkGzbNQLaa7xJfA=</prov:value>
  </prov:entity>
  <prov:entity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:id="themodifieddata">
    <prov:label>Data (e.g. SituationPublication)</prov:label>
    <prov:location>ITALY_NAP</prov:location>
    <prov:type>XML</prov:type>
    <prov:value>S52fkpF2rCEArSuwqyDA9tVjawUdrkGzbNQLaa7xJfA=</prov:value>
  </prov:entity>

  <prov:activity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:id="theobjectcreation">
    <prov:type>ex:MODIFIED</prov:type>
  </prov:activity>
  <prov:agent xmlns:ns1="http://www.w3.org/ns/prov#" ns1:id="agentidentifier">
    <prov:type>1.2.3.4</prov:type>
    <ex:agentcertificate>
      <ds:KeyInfo>
        <ds:X509Data>
          <!--Signer cert, issuer CN=arbolCA,OU=FVT,O=IBM,C=US, serial 4-->
          <X509Certificate>MIICXTCCA..</X509Certificate>
          <!-- Intermediate cert subject CN=arbolCA,OU=FVT,O=IBM,C=US                    issuer CN=tootiseCA,OU=FVT,O=Bridgepoint,C=US -->
          <X509Certificate>MIICPzCCA...</X509Certificate>
          <!-- Root cert subject CN=tootiseCA,OU=FVT,O=Bridgepoint,C=US -->
          <X509Certificate>MIICSTCCA...</X509Certificate>
        </ds:X509Data>
      </ds:KeyInfo>
    </ex:agentcertificate>
  </prov:agent>
  <prov:wasGeneratedBy>
    <prov:entity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="theobject"/>
    <prov:activity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="theobjectcreation"/>
    <prov:time>2023-11-10T12:15:55.028Z</prov:time>
  </prov:wasGeneratedBy>
  <prov:wasAssociatedWith>
    <prov:activity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="theobjectcreation"/>
    <prov:agent xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="agentidentifier"/>
  </prov:wasAssociatedWith>
  <prov:used>
    <prov:activity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="thedatamodification"/>
    <prov:entity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="thedata"/>
  </prov:used>
  <prov:wasDerivedFrom>
    <prov:generatedEntity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="thedatamodified"/>
    <prov:usedEntity xmlns:ns1="http://www.w3.org/ns/prov#" ns1:ref="thedata"/>
  </prov:wasDerivedFrom>

</prov:document>
```

## N.6 Digital Signature IBB

Name: Digital Signature IBB - DSIBB

### Rationale

This building block describes a general-purpose method based on a set of free standards, tools, and services aimed at facilitating the secure exchange of messages by enforcing such concepts as integrity and authentication. This building block provide the following services:

- Reference to the standards for eSignature (\*aDES), to facilitate business transactions across public administrations and private sector guaranteeing cross-border legal assurance through the eIDAS regulation (EU 910/2014)[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#40]
- Inline signature for XML documents through XML DSG[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#41]
- Inline signature for generic objects through CMS[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#42]
- Detached signature document, that can be downloaded ex-post or ex-ante via a defined endpoint
- Support for long-term signatures
- It does not describe "wet signatures" over documents.

The IBB is based on the following services.

[![](<https://docs.datex2.eu/exchange-2026/images/image114.png>)](<https://docs.datex2.eu/exchange-2026/images/image114.png>)

A *digital signature initiator* (DSI) is a service who has content at rest to share, in any form. The content is retrieved by a *digital signature verifier* (DSV) who needs to guarantee the authentication and the integrity of the data shared. In some case the DSV may use this IBB to guarantee a weak fair form of non-repudiation (see NRABB), as if the digital signature enjoys authentication the DSI cannot refuse to have originated the message.

In some cases, the digital signature may not be present in the message, but it could be *detached*, meaning that it is contained in a separate document and retrieved when the signature verification process takes place. Examples may include sending messages small in size that could not contain signature, for which the signature verification is made independently by the content documents; thus, there is a risk they will be made unavailable through revision or access control.

### Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| DSIBB-1-T | The XML content MAY conform to the XAdES schema for signatures as defined in:<br>• ETSI EN 319 132 Part 1, and Part 2 OR ETSI TS 101 903 and ETSI TS 103 171 "Electronic Signature and Infrastructures"<br>• This requirement does not further constrain any requirement as defined by the CEF eSig BB[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#43] | If the content is in form of XML, and if the signature enjoys legal value |
| DSIBB-2-T | Non-XML content MAY conform to CAdES technical specifications as defined in<br>• ETSI EN 319 122 CMS Advanced Electronic Signatures (CAdES) Part 1, and Part 2<br>• This requirement does not further constrain any requirement as defined by the CEF eSig BB | If the content is in form of object (neither XML or PDF) and the signature enjoys legal value |
| DSIBB-3-T | PDF content MAY be signed using PAdES as defined in<br>• ISO 32000-1, ETSI TS 102 778-1, ETSI TS 102 778-2, ETSI TS 102 778-3, ETSI TS 102 778-4, and ETSI TS 103 172<br>• This requirement does not further constrain any requirement as defined by the CEF eSig BB | If the content is in form of PDF and the signature enjoys legal value |
| DSIBB-4-T | The Digital Signature block (either enveloping or detached)<br>• SHALL use the hash algorithm sha256<br>• SHALL use the canonicalization algorithm "Canonical XML 1.1 with Comments" ([http://www.w3.org/2006/12/xml-c14n11\#WithComments](<http://www.w3.org/2006/12/xml-c14n11#WithComments>))<br>• MAY use the policy identifier as **urn:datexii:detached:2023** if the signature is Detached or **urn:datexii:enveloping:2023** if the signature is enveloping.<br>• SHOULD include a CommitmentTypeIndication element for the Purpose of Signature. Projects MAY agree on vocabulary, e.g., ETSI TS 119 172-1 V1.1.1. At minimum the following purposes SHALL be supported<br>• EMERGENCY, in case the content contain situation where the quality of service requires immediate attention<br>• NORMAL\_OPERATION, in case the content should follow normal operations |  |
| DSIBB-5-T | The DSI should make available the detached signature document through the following endpoint. Grouping with CPIBB is REQUIRED.<br>https://\<fqdn\>/\<ctx\>/dsi/retrieveDetachedSignature where<br>• \<fqdn\> is the fully qualified domain name<br>• \<ctx\> is any given context<br>The request SHALL be a GET containing the following parameters<br>• Id, a multivalue, comma-separated, string containing the identifier of the document for which the signature is to be verified. |  |
| DSIBB-6-T | The certificate SHALL have:<br>• KeyUsage bits (rfc5280): digitalSignature (asserted), nonrepudiation/contentCommitment (asserted),<br>• Basic Constraints: the certificate SHALL not have the CA bit asserted<br>• Extended Key Usage: according with rfc 5280, "if the extendend key usage is present, then the certificate MUST only be used for one of the purposes indicated". The KeyPurposeId SHALL BE id-kp-documentSigning (rfc 9336) 1.3.6.1.5.5.7.3.36.<br>Other certificate KeyUsage SHALL NOT be permitted. |  |
| DSIBB-7-T | The certificate verifier SHALL perform the checks on the KeyUsage, BasicConstraints, and ExtendedKeyUsage as defined in DSIBB-6-T |  |

### Similar IBB and Dependencies

The DEIBB is a similar IBB that may provide message signature over encryption, and it uses this IBB to provide signature details.

The CPIBB is required whenever a signature is used to be authenticated, thus the signer information is used by comparing with the expected certificate stored out of band.

### Technical Implementation

In order to implement DSIBB-5-T, the unique identifier of the document is its DigestValue after performing the canonicalization algorithms.

Particular attention shall be given to the implementation which perform manipulation to the data (e.g., indentation to XML, or changing endianness), as it may break the signature.

The following is an example of XaDES detached signature.

```
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
 <Signature Id="urn:oid:1.2.3.4" xmlns="http://www.w3.org/2000/09/xmldsig#">
  <SignedInfo>
   <CanonicalizationMethod Algorithm="http://www.w3.org/TR/2001/REC-xml-c14n-20010315#WithComments"/>
   <SignatureMethod Algorithm="http://www.w3.org/2000/09/xmldsig#rsa-sha1"/>
   <Reference Type="http://www.w3.org/2000/09/xmldsig#Manifest" URI="#DATEXIIManifest">
    <DigestMethod Algorithm="http://www.w3.org/2001/04/xmlenc#sha256"/>
    <DigestValue>FPekeMbf3zvJcPuRIzt9jMgLA2MVbgMkHtoQLjcuHMU=</DigestValue>
   </Reference>
  </SignedInfo>
  <SignatureValue>ZGxcXfZw</SignatureValue>
  <KeyInfo>
   <X509Data>
    <X509Certificate>MIICs</X509Certificate>
   </X509Data>
  </KeyInfo>
  <Object Id="object">
    <xad:QualifyingProperties Target="#DATEXIIManifest"
xmlns:xad="http://uri.etsi.org/01903/v1.3.2#">
     <xad:SignedProperties>
      <xad:SignedSignatureProperties>
       <xad:SigningTime>2023-09-15T18:35:07.417+02:00</xad:SigningTime>
       <xad:SigningCertificate>
        <xad:Cert>
         <xad:CertDigest>
          <ds:DigestMethod Algorithm="http://www.w3.org/2001/04/xmlenc#sha256" xmlns:ds="http://www.w3.org/2000/09/xmldsig#"/>
          <ds:DigestValue xmlns:ds="http://www.w3.org/2000/09/xmldsig#">Ve9ESrQ1jfiTuTSE+0Bbn5XNfiU=</ds:DigestValue>
         </xad:CertDigest>
         <xad:IssuerSerial>
          <ds:X509IssuerName xmlns:ds="http://www.w3.org/2000/09/xmldsig#">C=AU,ST=Some-State,O=Internet Widgits Pty Ltd</ds:X509IssuerName>
           <ds:X509SerialNumber xmlns:ds="http://www.w3.org/2000/09/xmldsig#">16950076479900136087</ds:X509SerialNumber>
         </xad:IssuerSerial>
        </xad:Cert>
       </xad:SigningCertificate>
       <xad:SignaturePolicyIdentifier>
        <xad:SignaturePolicyId>
         <xad:SigPolicyId>
          <xad:Identifier>urn:datexii:enveloping:2023</xad:Identifier>
         </xad:SigPolicyId>
         <xad:SigPolicyHash>
          <ds:DigestMethod Algorithm="http://www.w3.org/2001/04/xmlenc#sha256" xmlns:ds="http://www.w3.org/2000/09/xmldsig#"/>
           <ds:DigestValue xmlns:ds="http://www.w3.org/2000/09/xmldsig#">P92j589OEzVuc5ciSQXjQPt63+Q=</ds:DigestValue>
          </xad:SigPolicyHash>
         </xad:SignaturePolicyId>
        </xad:SignaturePolicyIdentifier>
       </xad:SignedSignatureProperties>
       <xad:SignedDataObjectProperties>
        <xad:CommitmentTypeIndication>
         <xad:CommitmentTypeId>
          <xad:Identifier>NORMAL_OPERATION</xad:Identifier>
         </xad:CommitmentTypeId>
         <xad:AllSignedDataObjects/>
        </xad:CommitmentTypeIndication>
       </xad:SignedDataObjectProperties>
      </xad:SignedProperties>
     </xad:QualifyingProperties>
     <Manifest Id="DATEXIIManifest">
      <Reference URI="urn:oid:1.2.3.4.5.6.7.8">
       <Transforms>
        <Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"/>
         </Transforms>
          <DigestMethod Algorithm="http://www.w3.org/2001/04/xmlenc#sha256"/>
           <DigestValue>ZS/RHCdXoTMpNvm0IhfshiI7DIE=</DigestValue>
     </Reference>
     <Reference URI="urn:oid:1.5.6.7.9">
      <!—Reference to all the detached documents -->
     </Reference>
    </Manifest>
   </Object>
</Signature>
```

## N.7 Audit Syntax IBB

Name: Audit Syntax IBB - ASIBB

### Rationale

The standardization of the syntax of logs and audit trail is crucial to achieve interoperability in several ways. Forensic analysis, for instance, may leverage a common set of audit trail with the same syntax shared in a distributed setting. This IBB is intended to provide a surveillance logging function. In particular it captures all security events that are detected. Notably, logs provided by this IBB are not intended for debugging purpose.

The format of the audit trail is JSON, and the format is as follows.

| Log Element | Optionality | Usage Convention |
| --- | --- | --- |
| AuditEventId | R | Unique ID according with rfc 4122 |
| role | R | The role, e.g., server or client |
| category | R | Contains the system category, i.e., the event being performed |
| ↳ coding.system | R | Contains the string urn\_napcore\_audit\_2023 |
| ↳ coding.code | R | Contains the string according with the following table<br>• 110000, Physical Access<br>• 110001, Login<br>• 110002, Logout<br>• 110003, Access Control Decision<br>• 110004, Backup<br>• 110005, Restore<br>• 110006, Configuration Change<br>• 110007, Potential Reconnaissance activity (e.g., nmap scan)<br>• 110008, Log System Events, log system start<br>• 110009, Log System Events, log system stop<br>• 110010, TLS Certificate Usage<br>• 110011, Rekeying<br>• 110012, Session Management Failures |
| ↳ coding.display | O | Contains the description of the audit |
| recorded | R | Contain the event time in ISO 8601 |
| outcome | R | Contains the information about the outcome of the event |
| ↳ system | O | Contains the string urn\_napcore\_audit\_2023 |
| ↳ code | O | It contains the string according with the following table<br>• 111000, SUCCESS<br>• 111001, FAILURE<br>• 111002, MAJOR\_FAILURE |
| ↳ display | O | Contains the description of the event |
| severity | O | Contains the information about the severity of the event |
| ↳ system | O | Contains the string urn\_napcore\_audit\_2023 |
| ↳ code | O | It contains the string according with the following table<br>• 112000, EMERGENCY<br>• 112001, ALERT<br>• 112003, INFO |
| ↳ display | O | Contains the description of the event |
| who | R | Contains the information about who did the event |
| ↳ system | O | Contains the string urn\_napcore\_audit\_2023 |
| ↳ code | O | It contains the string according with the following table<br>• 113000, Indicates that the description contains the application identification (e.g., "Dell Computer")<br>• 113001, Indicates that the description contains the hostname<br>• 113002, Indicates that the description contains the ip address<br>• 113003, Indicates that the description contains the Subject Alternative Name |
| ↳ display | O | Contains the description of the event according with the code |
| ↳ idp | O | Contains the human readable name of the identity provider |
| destination | R | Contains the information about the destination of the event |
| ↳ system | O | Contains the string urn\_napcore\_audit\_2023 |
| ↳ code | O | It contains the string according with the following table<br>• 113000, Indicates that the description contains the application identification (e.g., "Dell Computer")<br>• 113001, Indicates that the description contains the hostname<br>• 113002, Indicates that the description contains the ip address<br>• 113003, Indicates that the description contains the Subject Alternative Name |
| ↳ display | O | Contains the description of the event according with the code |
| origin | R | Contains the information about the origin of the event |
| ↳ system | O | Contains the string urn\_napcore\_audit\_2023 |
| ↳ code | O | It contains the string according with the following table<br>• 113000, Indicates that the description contains the application identification (e.g., "Dell Computer")<br>• 113001, Indicates that the description contains the hostname<br>• 113002, Indicates that the description contains the ip address<br>• 113003, Indicates that the description contains the Subject Alternative Name |
| ↳ display | O | Contains the description of the event according with the code |

The following contains an example of the audit trail

```
{
   "AuditEventId":"b0b40be1-c7ad-4724-8676-9f42d5026347",
   "role":"server",
   "category":[
      {
         "coding":[
            {
               "system":"urn_napcore_audit_2023",
               "code":"110000",
               "display":"Physical Access"
            }
         ]
      }
   ],
   "recorded":"2022-10-31T09:00:00.594Z",
   "outcome":[
      {
         "system":"urn_napcore_audit_2023",
         "code":"111000",
         "display":"SUCCESS"
      }
   ],
   "severity":[
      {
         "system":"urn_napcore_audit_2023",
         "code":"112002",
         "display":"INFO"
      }
   ],
   "who":[
      {
         "system":"urn_napcore_audit_2023",
         "code":"113001",
         "display":"mmasi@autostrade.it",
         "idp":"NAPCORE IdP"
      }
   ],
   "destination":[
      {
         "system":"urn_napcore_audit_2023",
         "code":"113001",
         "display":"192.168.1.1"
      }
   ],
   "origin":[
      {
         "system":"urn_napcore_audit_2023",
         "code":"113001",
         "display":"192.168.1.2"
      }
   ]
}
```

### Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| ATIBB-1-T | Each system SHALL have a list of implemented actions according with the category.coding.code event list. |  |
| ATIBB-2-T | For each implemented service, an audit trail for both client and server SHALL be available. |  |

### Similar IBB and Dependencies

No similar IBBs are relevant for this system. The ATIBB SHALL run after the implementation of CTABB.

### Technical Implementation

The Audit Trail shall be sent to a log repository using a mechanism not further specified by this IBB. Use of syslog MAY be required in future. Sending an audit trail SHOULD NOT halt the transaction. Audit Trails are sent in best effort.

Test Assertions and exploitation suggestions

| TA id | ATIBB-1-T |
| --- | --- |
| **Normative Source:** | Each system SHALL have a list of implemented actions according with the category.coding.code event list. |
| **Target** | The SuC in design phase |
| **Prerequisite** | n/a |
| **Prescription Level** | Required |
| **Predicate** | It shall be checked the existence of a list of implemented actions |
| **Variable** |  |

| TA id | ATIBB-2-T |
| --- | --- |
| **Normative Source:** | For each implemented service, an audit trail for both client and server SHALL be available |
| **Target** | The SuC in test environment |
| **Prerequisite** | The list of implemented service is available for both client and server, and the systems are implemented |
| **Prescription Level** | Required |
| **Predicate** | After triggering all the transactions needed to reproduce all the services implemented, it shall be checked if the required artifacts are correctly available |
| **Variable** |  |

## N.8 JWT IBB

Name: JWT IBB - JWTIBB

### Rationale

This IBB implements Authorization on RESTFul transactions by means of JSON Web Tokens requested using OAuth 2.0, without restricting the way how the token is obtained (e.g., using one of the available OAuth 2.0/2.1 methods, including PKCE). This building block provides a minimum set of attributes set of claims.

JWT is a compact means to represent claims transferred by two parties, encoded in JSON, and signed using JSON Web Signatures. Thus, a JWT is integrity protected, and can be authenticated (signed by the Authorization Server). In fact, when using a flow, OAuth 2.0 SHALL return a JSON web token.

### Requirements

| Brief name | Description | Variability Point |
| --- | --- | --- |
| JWTIBB-1-T | The JSON Web Token SHALL be signed |  |

### Similar IBB and Dependencies

No similar IBBs are available. This IBB SHALL BE implemented after the CTABB.

### Technical Implementation

JWT token shall be signed as specified in JSON Web Signature \[rfc7515\]. If signed, the JWS Compact Serialization, shall be used as described in RFC7515. The following signature algorithms SHALL be supported:

- HS256: HMAC using SHA-256 hash algorithm
- RS256: RSA using SHA-256 hash algorithm

The following algorithms SHOULD be supported

- ES256: ECDSA using P-256 curve
- SHA-256 hash algorithms ("ES256").

> [!NOTE]
>
> it is recommended to use asymmetric methods for signing access token to avoid the storage and hardcoding of sensitive symmetric keys.

The following claims MUST be present, and the values MUST be used by the Audit Trail SBB:

- *iss*: a single valued string identifying the instance which issued the access token.
- *sub*: if known, an unique identifier of the principal; the client\_id otherwise
- *client\_id*: identifier of the client for which the token is issued
- *aud*: an array of identifier strings for the resource server endpoints to be accessed \[JWT Section 2.2\]. In the special case when the JWT has one audience, the "aud" value may be a single case-sensitive string. In special environments, it may be a generic string identifying the "context"
- *jti*: a unique identifier for the JWT access token
- *exp*: Expiration time of the token in Numeric Date Format
- *scope*: (OPTIONAL) the scope granted by the Authorization server
- *nbf*: the earliest time in Numeric Date Format the token shall be accepted
- *iat*: The issuing date in Numeric Date format

An example of token is as follows (without the signature)

```
{
    "iss": "urn:vendor:sts",
    "sub": "b3ca1045-aa8b-42f9-9fd9-e0cbf5cb90a7",
    "aud": "http://openapi.datex/res1",
    "exp": 1438251487,
    "nbf": 1438251187,
    "iat": 1438251187,
    "scope": "PIM-DEFINED-TRANSACTION",
}
```

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#15]: See, e.g., [https://cheatsheetseries.owasp.org/cheatsheets/Transport\_Layer\_Protection\_Cheat\_Sheet.html](<https://cheatsheetseries.owasp.org/cheatsheets/Transport_Layer_Protection_Cheat_Sheet.html>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#16]: See, e.g., [https://cpoc.jrc.ec.europa.eu/](<https://cpoc.jrc.ec.europa.eu/>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#17]: See, e.g., [https://www.darkreading.com/risk/researcher-poor-ssl-implementations-leave-many-sites-at-risk](<https://www.darkreading.com/risk/researcher-poor-ssl-implementations-leave-many-sites-at-risk>) (however we should find a better reference).

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#18]: See, e.g., SSL Striping, SSL Hijacking.

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#19]: This is known as mTLS, or 2-way TLS.

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#20]: Dowling, B., Fischlin, M., Günther, F. et al. A Cryptographic Analysis of the TLS 1.3 Handshake Protocol. J Cryptol 34, 37 (2021). https://doi.org/10.1007/s00145-021-09384-1

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#21]: See M. Fischlin and F. Günther, "Replay Attacks on Zero Round-Trip Time: The Case of the TLS 1.3 Handshake Candidates," *2017 IEEE European Symposium on Security and Privacy (EuroS&P)*, Paris, France, 2017, pp. 60-75, doi: 10.1109/EuroSP.2017.18.

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#22]: See, e.g., [https://owasp.org/www-community/controls/Certificate\_and\_Public\_Key\_Pinning](<https://owasp.org/www-community/controls/Certificate_and_Public_Key_Pinning>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#23]: See Höller, P., Krumeich, A., Lo Iacono, L. (2021). *XML Signature Wrapping Still Considered Harmful: A Case Study on the Personal Health Record in Germany*. In: Jøsang, A., Futcher, L., Hagen, J. (eds) ICT Systems Security and Privacy Protection. SEC 2021. IFIP Advances in Information and Communication Technology, vol 625. Springer, Cham.

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#24]: See, e.g., [https://www.eff.org/deeplinks/2011/03/iranian-hackers-obtain-fraudulent-https](<https://www.eff.org/deeplinks/2011/03/iranian-hackers-obtain-fraudulent-https>) and the ENISA’s report on the Operation Black Tulip [https://www.enisa.europa.eu/media/news-items/operation-black-tulip](<https://www.enisa.europa.eu/media/news-items/operation-black-tulip>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#25]: See, e.g., [https://chromium.googlesource.com/chromium/src/+/refs/heads/main/net/docs/certificate-transparency.md\#Locally\_trusted-CAs](<https://chromium.googlesource.com/chromium/src/+/refs/heads/main/net/docs/certificate-transparency.md#Locally_trusted-CAs>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#26]: See, e.g., [https://owasp.org/www-project-mobile-top-10/2016-risks/m3-insecure-communication](<https://owasp.org/www-project-mobile-top-10/2016-risks/m3-insecure-communication>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#27]: See, e.g., [https://d3fend.mitre.org/technique/d3f:CertificatePinning/](<https://d3fend.mitre.org/technique/d3f:CertificatePinning/>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#28]: See [https://www.oasis-open.org/committees/tc\_home.php?wg\_abbrev=wss](<https://www.oasis-open.org/committees/tc_home.php?wg_abbrev=wss>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#29]: See [http://www.ws-i.org/Profiles/BasicSecurityProfile-1.1.html\#TransportLayerMechanisms](<http://www.ws-i.org/Profiles/BasicSecurityProfile-1.1.html#TransportLayerMechanisms>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#30]: See [https://www.w3.org/Submission/WS-Policy/](<https://www.w3.org/Submission/WS-Policy/>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#31]: XXXX MISSING REFERENCE.

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#32]: See, e.g., [https://owasp.org/www-pdf-archive/07A\_Breaking\_XML\_Signature\_and\_Encryption\_-\_Juraj\_Somorovsky.pdf](<https://owasp.org/www-pdf-archive/07A_Breaking_XML_Signature_and_Encryption_-_Juraj_Somorovsky.pdf>) but in particular Tibor Jager, Juraj Somorovsky: *How To Break XML Encryption* - In Proceedings of the 18th ACM Conference on Computer and Communications Security (CCS), 2011.

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#33]: See, e.g., Secure Sessions for Web Services, [https://www.microsoft.com/en-us/research/wp-content/uploads/2016/02/secure-sessions-sws.pdf](<https://www.microsoft.com/en-us/research/wp-content/uploads/2016/02/secure-sessions-sws.pdf>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#34]: Notably that this specification is only aimed at the security part of the eDelivery building block, as defined in section 3.2.6 of [https://ec.europa.eu/digital-building-blocks/wikis/display/DIGITAL/eDelivery+AS4+-+1.15](<https://ec.europa.eu/digital-building-blocks/wikis/display/DIGITAL/eDelivery+AS4+-+1.15>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#35]: See [https://cheatsheetseries.owasp.org/cheatsheets/SAML\_Security\_Cheat\_Sheet.html](<https://cheatsheetseries.owasp.org/cheatsheets/SAML_Security_Cheat_Sheet.html>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#36]: See Security section of [https://ec.europa.eu/digital-building-blocks/wikis/display/DIGITAL/eDelivery+AS4+-+1.15](<https://ec.europa.eu/digital-building-blocks/wikis/display/DIGITAL/eDelivery+AS4+-+1.15>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#37]: Notably, part of this work is obtained from M. Masi et al., *Decentralised provenance for healthcare data*, International Journal of Medical Informatics, Volume 141, 2020, Elsevier.

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#38]: See [https://www.w3.org/TR/prov-overview/](<https://www.w3.org/TR/prov-overview/>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#39]: See [https://www.w3.org/TR/2013/NOTE-prov-xml-20130430/](<https://www.w3.org/TR/2013/NOTE-prov-xml-20130430/>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#40]: See, e.g., [https://ec.europa.eu/digital-building-blocks/wikis/display/DIGITAL/Standards+and+specifications](<https://ec.europa.eu/digital-building-blocks/wikis/display/DIGITAL/Standards+and+specifications>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#41]: See, e.g., [https://www.w3.org/TR/xmldsig-core/](<https://www.w3.org/TR/xmldsig-core/>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#42]: See, e.g., [https://www.rfc-editor.org/rfc/rfc8933](<https://www.rfc-editor.org/rfc/rfc8933>)

[^/exchange-2026/annex/annex-n-cybersecurity-architecture-implementing-building-blocks-repository/#43]: See, e.g., [https://ec.europa.eu/digital-building-blocks/wikis/display/DIGITAL/Standards+and+specifications](<https://ec.europa.eu/digital-building-blocks/wikis/display/DIGITAL/Standards+and+specifications>)
