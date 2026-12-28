# Annex H (informative) Collaborative ITS services exchange patterns

Based on data delivery model and Annex G and after the previously reported consideration one may consider that several choices exist for the service request and feedback implementation (no atomic transaction needed).

**It is fully based on information delivery:**

- CIS service request publication notified to CIS involved partner by requester node;
- CIS feedback publication notified to service requester by CIS involved partners.

  This pattern implies 2 one-way communications that could be based on data delivery business scenario PIM:

  - Agreement, when needed, and execution delivered from CIS requester to implied nodes;
  - Feedback, other way round, from implied nodes to CIS requester.

This implementation of CIS exchange can be implemented in currently available data delivery FEP and exchange pattern platform based on modelling service requests and feedback information as payload content.
