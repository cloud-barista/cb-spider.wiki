<br>

### [CB-Spider Swagger Information]
- Swagger-based REST API Documentation: _since [CB-Spider v0.9.4](https://github.com/cloud-barista/cb-spider/releases/tag/v0.9.4)_

| **CB-Spider Swagger Info** | **Link** |
|----------------------------|---------------------------------------------------|
| API Documentations | • [https://github.com/cloud-barista/cb-spider/tree/master/api](https://github.com/cloud-barista/cb-spider/tree/master/api) ([for v0.12.0](https://github.com/cloud-barista/cb-spider/tree/v0.12.0/api)) |
| Swagger UI on Spider Server | • [http://localhost:1024/spider/api](http://localhost:1024/spider/api) |
| Cloud-Barista Swagger UI | • [Cloud-Barista Swagger UI](https://cloud-barista.github.io/api?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml) ([for v0.12.0](https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/v0.12.0/api/swagger.yaml)) |

<br>

#### ※ Note: How to Use Swagger UI with a Remote Spider Server
- **1. Set up port forwarding (local:1024 → Spider Server:1024)**
  ```
  ssh -L 1024:localhost:1024 ubuntu@{spider_server_ip}
  ```
- **2. Use Swagger UI to access/operate Remote Spider API**
  - • Browser: http://{spider_server_ip}:1024/spider/api

<br>

#### ※ Note: Overview & Usage Guide for Each API
- Provides User Guide, Concept Guide, and other API-related guides  
- Mainly referenced in Create API documents for resource creation

<br>

<p align="center">
<img width=850 src="https://github.com/user-attachments/assets/9230ef55-4345-4fd2-94eb-692f95635444">
<br>
<b>[Swagger UI: Example of API Overview & Usage Guide]</b>
<br><br>
</p>
