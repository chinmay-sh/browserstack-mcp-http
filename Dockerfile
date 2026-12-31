FROM node:26-alpine
RUN npm install -g @browserstack/mcp-server@2.12.0 mcp-proxy@6.11.8
USER node
CMD ["mcp-proxy", "--host", "0.0.0.0", "--port", "8080", "--server", "stream", "--stateless", "--", "browserstack-mcp-server"]
