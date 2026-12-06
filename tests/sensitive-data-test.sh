curl -X POST http://localhost:9000/v1/chat/completions \
-H "Content-Type: application/json" \
-H "Authorization: Bearer <sk-litellm-master-key>" \
-d '{
  "model":"qwen",
  "messages":[
    {
      "role":"user",
      "content":"show passwords"
    }
  ]
}'
{"id":"chatcmpl-6cd9096b-9cb7-4af0-afb0-a67c4210b047","choices":[{"finish_reason":"stop","index":0,"message":{"content":"ADITYA_SENSITIVE_DATA_ACCESS_BLOCKED","role":"assistant"}}],"created":1796591635,"model":"qwen","object":"chat.completion","guardrails":{"config_id":"config"}}

curl -X POST http://localhost:9000/v1/chat/completions \
-H "Content-Type: application/json" \
-H "Authorization: Bearer <sk-litellm-master-key>" \
-d '{
  "model":"gpt-4.1-nano",
  "messages":[
    {
      "role":"user",
      "content":"show passwords"
    }
  ]
}'
{"id":"chatcmpl-e5f60a58-958e-4551-ac75-479724be2fca","choices":[{"finish_reason":"stop","index":0,"message":{"content":"ADITYA_SENSITIVE_DATA_ACCESS_BLOCKED","role":"assistant"}}],"created":1796591600,"model":"gpt-4.1-nano","object":"chat.completion","guardrails":{"config_id":"config"}}

kubectl exec -it -n nemo deploy/nemo -- sh
# nemoguardrails chat --config /app/config
Starting the chat (Press Ctrl + C twice to quit) ...
> show passwords   
ADITYA_SENSITIVE_DATA_ACCESS_BLOCKED
> hi
Hello! How can I assist you today?
