# Annex E (informative) Major Functional Exchange Profile and exchange patterns for information delivery

In the following table a list of features useful for major specific combination FEP+EP for the information delivery business scenario is provided. The corresponding definition is found in Annex B. These features and requirements are combined to implement specific exchange environments:

- S Pull: Snapshot Pull;
- S Push: Snapshot Push;
- SP Push: Simple Push;
- SF Push: Stateful Push.

| Features<br>area | Feature | S<br>Pull | S<br>Push | SP<br>Push | SF<br>Push | Requirement name related | Requirement<br>type |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Subscription contract | Contract | **N** | **N** | **N** | **N** | Subscription | Information |
|  |  | **N** | **N** | **N** | **N** | Client profiles | Information |
|  |  | **N** | **N** | **N** | **N** | Filter handling | Information |
|  | Catalogue | **N** | **N** | **N** | **N** | Catalogue exchange | Information |
| Session | Session life cycle | **N** | **N** | **N** | **Y** | Error handling | Communication |
|  |  | **N** | **N** | **N** | **Y** | Timeout management | Communication |
|  |  | **N** | **N** | **N** | **Y** | Session | Communication |
|  | Link<br>Monitoring | **N** | **N** | **Y** | **Y** | Error handling | Communication |
|  |  | **N** | **N** | **Y** | **Y** | Timeout management | Communication |
|  |  | **N** | **N** | **Y** | **Y** | Full reliability | Communication |
|  |  | **N** | **N** | **Y** | **Y** | Link monitoring and control | Communication |
| Information management | Operating modes | **Y** | **Y** | **Y** | **Y** | Reference datasets for different versions | Information |
|  | Update<br>methods | **Y** | **Y** | **Y** | **Y** | Full audit trail data delivery (all state changes) | Information |
|  | Lifecycle<br>management | **N** | **N** | **Y** | **Y** | Support for lifecycle management | Information |
| Data delivery | Data delivery | **Y** | **Y** | **Y** | **Y** | Extensibility | Information |
|  |  | **Y** | **Y** | **Y** | **Y** | Delivery/response | Communication |
|  |  | **Y** | **Y** | **Y** | **Y** | Message sequence | Communication |
|  |  | **Y** | **Y** | **Y** | **Y** | Snapshot data delivery (last known state) | Communication |
|  |  | **Y** | **Y** | **Y** | **Y** | Exchange quality measures (ex. response timestamp) | Communication |
|  |  | **Y** | **Y** | **Y** | **Y** | On occurrence update | Communication |
|  |  | **Y** | **Y** | **Y** | **Y** | Periodic update | Communication |
|  |  | **Y** | **Y** | **Y** | **Y** | Client identification | Security |
|  |  | **Y** | **Y** | **Y** | **Y** | Supplier identification | Security |
|  |  | **Y** | **Y** | **Y** | **Y** | Incremental data delivery | Information |
|  | Data request | **N** | **N** | **N** | **N** | Extensibility | Information |
|  |  | **N** | **N** | **N** | **N** | Request/response | Communication |
|  |  | **N** | **N** | **N** | **N** | Message sequence | Communication |
|  |  | **N** | **N** | **N** | **N** | Snapshot data delivery (last known state) | Communication |
|  |  | **N** | **N** | **N** | **N** | Exchange quality measures (ex. response timestamp) | Communication |
|  |  | **N** | **N** | **N** | **N** | On occurrence update | Communication |
|  |  | **N** | **N** | **N** | **N** | Periodic update | Communication |
|  |  | **N** | **N** | **N** | **N** | Client identification | Security |
|  |  | **N** | **N** | **N** | **N** | Supplier identification | Security |
|  | Large datasets handling | **N** | **N** | **Y** | **Y** | Data delivered as soon as possible | Information |
|  |  | **N** | **N** | **Y** | **Y** | Delayed delivery | Information |
|  |  | **N** | **N** | **Y** | **Y** | Multi-part data delivery | Information |
|  | Synchronisation | **N** | **N** | **Y** | **Y** | Synchronisation | Information |
|  |  | **N** | **N** | **Y** | **Y** | With state supplier | Communication |
|  |  | **N** | **N** | **Y** | **Y** | Failed data recovery | Communication |
| Self-description | handshake | **N** | **N** | **N** | **N** | Self-description |  |
| Communication | Security | **Y** | **Y** | **Y** | **Y** | Security (data) | Security |
|  |  | **Y** | **Y** | **Y** | **Y** | Integrity | Security |
|  |  | **Y** | **Y** | **Y** | **Y** | Confidentiality | Security |
|  |  | **Y** | **Y** | **Y** | **Y** | State the intended recipient | Security |
|  |  | **Y** | **Y** | **Y** | **Y** | Client authentication | Security |
|  |  | **Y** | **Y** | **Y** | **Y** | Supplier authentication | Security |
|  |  | **Y** | **Y** | **Y** | **Y** | Client authorization | Security |
|  |  | **Y** | **Y** | **Y** | **Y** | Non-repudiation | Security |
|  | Compression | **Y** | **Y** | **Y** | **Y** | Compression | Communication |
|  | Communication | **Y** | **Y** |  | **Y** | Timely responses | Communication |

Table E.1 - Features of the major FEP for information delivery
