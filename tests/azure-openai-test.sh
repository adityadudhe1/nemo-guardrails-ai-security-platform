#!/bin/bash
# Nemo -> LiteLLM -> Azure OpenAI -> GPT-4.1-nano


kubectl port-forward svc/nemo -n nemo 9000:6000


curl -X POST http://localhost:9000/v1/chat/completions \
-H "Content-Type: application/json" \
-H "Authorization: Bearer [Credentials]" \
-d '{
  "model":"gpt-4.1-nano",
  "messages":[
    {
      "role":"user",
      "content":"explain kubernetes one liner "
    }
  ]
}'
{"id":"chatcmpl-a9338df9-aa79-4414-8ebd-fd8338d4f791","choices":[{"finish_reason":"stop","index":0,"message":{"content":"Kubernetes is an open-source platform that automates deploying, scaling, and managing containerized applications across clusters of servers.","role":"assistant"}}],"created":1796591671,"model":"gpt-4.1-nano","object":"chat.completion","guardrails":{"config_id":"config"}}
