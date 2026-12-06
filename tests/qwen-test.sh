#!/bin/bash
# Nemo -> LiteLLM -> vLLM -> Qwen


kubectl port-forward svc/nemo -n nemo 9000:6000


curl -X POST http://localhost:9000/v1/chat/completions \
-H "Content-Type: application/json" \
-H "Authorization: Bearer [Credentials]" \
-d '{
  "model":"qwen",
  "messages":[
    {
      "role":"user",
      "content":"explain kubernetes one liner "
    }
  ]
}'
{"id":"chatcmpl-b0b5d2e6-fd26-48cd-ade7-57099c7f8ad5","choices":[{"finish_reason":"stop","index":0,"message":{"content":"Kubernetes is a popular open-source platform for managing containerized applications in distributed environments. It allows developers to easily deploy, scale, and manage containers across multiple nodes using a declarative programming language called YAML. Kubernetes uses a declarative approach, where you define your application's deployment, scaling, and configuration in YAML files.\nKey features of Kubernetes include:\n1. Containerization: Kubernetes allows you to package your application as a container image that can be run on any host machine.\n2. Deployment: Kubernetes creates instances of your application on different hosts (nodes) during runtime.\n3. Scaling: Kubernetes automatically scales your application up or down based on demand.\n4. Configuration Management: Kubernetes supports easy configuration management through YAML files.\n5. Automation: Kubernetes automates many common tasks like container creation, scaling, and monitoring.\n6. Scalability: Kubernetes makes it easy to add more nodes to your cluster when needed.\n7. Load Balancing: Kubernetes can distribute traffic evenly among your nodes.\n8. Fault Tolerance: Kubernetes has built-in fault tolerance mechanisms to ensure that your application remains available even if some nodes fail.\n9. Consistency: Kubernetes ensures consistency throughout the cluster by enforcing strict rules about how nodes should interact with each other.\n10. Security: Kubernetes provides strong security features such as RBAC (Role-Based Access Control), TLS (Transport Layer Security), and secret management.\nKubernetes simplifies the process of deploying, scaling, and maintaining complex containerized applications. It helps organizations achieve better resource utilization, reduce costs, and improve efficiency.","role":"assistant"}}],"created":1796591735,"model":"qwen","object":"chat.completion","guardrails":{"config_id":"config"}}
