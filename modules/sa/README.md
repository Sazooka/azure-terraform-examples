# Storage account (sa)

**Azure Storage Accounts** contain all Azure Storage data objects (Blobs, Files, Queues, and Tables).
This document focuses on the design of the **storage account itself**, rather than the content of each data object.

The actual IaC implementation will follow a cost-optimized minimal configuration, assuming that the first deployment must be inexpensive.
Below are two major perspectives to consider.
These points are often assumed to be “common understanding” in organizations, yet in reality they tend to be vague during design.
Use them as reference.

## 1. What kind of data will be stored?
The type of data placed in the storage account significantly affects requirements such as performance, security, retention, and cost.
* Sensitive or regulated data
If handling personal information, audit logs, or any data requiring strict access control:
  * Create a dedicated Resource Group and dedicated Storage Account
  * Define clear RBAC and operational boundaries
  * Strengthen the security boundary using network configurations such as Private Endpoints and Firewall Rules
> Note: A Resource Group functions well as an operational boundary, but it is weak as a security boundary.
  Network-level security must be combined with RBAC.

* Read/write frequency and performance requirements
  * High-volume workloads (ETL, analytics) may require Premium performance tiers
  * For metadata storage or files related to generative AI workflows, Standard tiers are often sufficient

* Long-term log retention
  * When log data must be kept for years, rarely accessed, or is owned by a different team, it is common to place it in a separate Storage Account. 
  Estimate cost based on:
   * Expected yearly data volume
   * Required retention period
   * Access frequency
  Use the Azure Pricing Calculator for cost estimates. 

## 2. Where does the data come from, and who handles it?
You must identify where the data originates, who writes it, and who reads or manages it.

* How the data arrives
If Azure services or applications write data into the account:

  * Use Private Endpoints to avoid public traffic
  * Ensure safe transfer inside your private network

If accepting data from external sources:

  * Restrict allowed IP ranges
  * Enforce authentication mechanisms
  * Do not allow open access to the storage account

For organizations using cloud proxy services such as **Zscaler** or **Cisco Umbrella**, multiple organizations may share the same public IP.
Therefore, in addition to IP filtering, also consider:

  * Azure AD authentication
  * Managed Identity
  * Other layered authentication mechanisms

* Who writes the data, and who reads it
Separate permissions for:

  * Writers
  * Readers
  * Administrators

Assign only the minimal required roles (Storage Blob Data Contributor, Storage Blob Data Reader, etc.) to teams or individuals.

* Which application or service writes the data

Clarify which identity and which network path each application or service should use when writing.
| Data Object       | Use Cases                          | Characteristics                                      |
| ----------------- | ---------------------------------- | ---------------------------------------------------- |
| **Blob Storage**  | Images, videos, log files, backups | Unstructured data                                    |
| **File Storage**  | File sharing                       | SMB protocol, mountable from VMs                     |
| **Queue Storage** | Message queues, async workflows    | Decoupled communication between applications         |
| **Table Storage** | NoSQL, log data                    | Lightweight key-value store (simpler than Cosmos DB) |


**Example: Container Apps**
```hcl
```


## 3. Storage Account Naming Rules
* Names must contain lowercase letters and numbers only. Uppercase letters are not allowed.
* Hyphens (-) and other special characters are not allowed.
* Names must follow strict length constraints (3–24 characters).
* Once a name is used, it cannot be reused even after the storage account is deleted.
   * In one project, I changed a suffix from xx to xz to satisfy naming rules, and the customer later asked me to “fix it back.” It was a good reminder that a small naming decision can easily turn into rework. 


## 4. Dedicated Storage Account for Logs

It is recommended to place log data in a separate, dedicated Storage Account rather than mixing it with other data.

* **Use Immutable Storage (WORM)**
  * Apply Write Once, Read Many policies to prevent tampering or deletion of logs
  * Especially important when compliance requirements (audit trails, legal hold) apply

* **Optimize access tiers**
  * Recent logs: Hot or Cool tier
  * Logs older than several months to a year: move to Archive tier to reduce costs
  * Use lifecycle management policies to automate tier transitions

* **Benefits of separation**
  * Isolates logs from accidental deletion or overwrite risks in application accounts
  * Allows independent RBAC and network restrictions scoped to logs only
  * Simplifies cost allocation and audit boundaries


### Terraform Example
**modules/snet/main.tf:**
```hcl
```hcl

```



**env/dev/dev.tfvars:**
```hcl
```

**env/stg/stg.tfvars:**
```hcl
```

**env/prod/prod.tfvars:**
```hcl
```

**Benefits:**
