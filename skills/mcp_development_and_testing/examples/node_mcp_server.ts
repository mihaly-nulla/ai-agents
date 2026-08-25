/**
 * Production Template for a TypeScript / Node.js MCP Server.
 *
 * Requirements:
 *   npm install @modelcontextprotocol/sdk zod
 *
 * Run:
 *   npx ts-node node_mcp_server.ts
 *   or compile with tsc and run with node
 */

import { Server } from "@modelcontextprotocol/sdk/server/index.js";
import { StdioServerTransport } from "@modelcontextprotocol/sdk/server/stdio.js";
import {
  CallToolRequestSchema,
  ListToolsRequestSchema,
} from "@modelcontextprotocol/sdk/types.js";
import { z } from "zod";

const server = new Server(
  {
    name: "custom-ts-mcp-server",
    version: "1.0.0",
  },
  {
    capabilities: {
      tools: {},
    },
  }
);

// 1. Define available tools
server.setRequestHandler(ListToolsRequestSchema, async () => {
  return {
    tools: [
      {
        name: "format_text",
        description: "Formats and transforms an input string.",
        inputSchema: {
          type: "object",
          properties: {
            text: { type: "string", description: "The string to transform" },
            casing: {
              type: "string",
              enum: ["uppercase", "lowercase", "capitalize"],
              description: "Target casing format",
            },
          },
          required: ["text"],
        },
      },
    ],
  };
});

// 2. Handle tool calls
server.setRequestHandler(CallToolRequestSchema, async (request) => {
  const { name, arguments: args } = request.params;

  // IMPORTANT: Log exclusively to console.error (stderr), NEVER console.log (stdout)
  console.error(`[DEBUG] Handling tool call '${name}' with arguments:`, args);

  if (name === "format_text") {
    const text = String(args?.text ?? "");
    const casing = String(args?.casing ?? "uppercase");

    let result = text;
    if (casing === "uppercase") result = text.toUpperCase();
    else if (casing === "lowercase") result = text.toLowerCase();
    else if (casing === "capitalize")
      result = text.charAt(0).toUpperCase() + text.slice(1);

    return {
      content: [
        {
          type: "text",
          text: result,
        },
      ],
    };
  }

  throw new Error(`Tool not found: ${name}`);
});

// 3. Connect via Stdio Transport
async function main() {
  const transport = new StdioServerTransport();
  await server.connect(transport);
  console.error("MCP Server is running and listening on Stdio...");
}

main().catch((err) => {
  console.error("Fatal error in MCP Server:", err);
  process.exit(1);
});
