#!/bin/bash


curl http://localhost:9000/v1/models \
-H "Authorization: Bearer [Credentials]"
{"data":[{"id":"qwen","created":1677610602,"object":"model","owned_by":"openai"},{"id":"gpt-4.1-nano","created":1677610602,"object":"model","owned_by":"openai"}]}
