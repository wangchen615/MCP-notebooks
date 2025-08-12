# Model Context Protocol (MCP) Learning Notebooks

This repository contains a comprehensive series of Jupyter notebooks that teach you how to work with the Model Context Protocol (MCP), a standardized protocol for connecting AI systems with various data sources and tools.

## Overview

The Model Context Protocol (MCP) enables secure, standardized connections between AI applications and external data sources, tools, and services. This course takes you from basic chatbot implementation to creating and deploying sophisticated MCP servers and clients.

## Course Structure

### 📚 Lesson 3: Chatbot Example (`L3.ipynb`)
**Introduction to the Foundation**
- Learn the basic chatbot structure that you'll enhance throughout the course
- Implement tool definitions for arXiv paper search and information extraction
- Understand tool execution, schema definition, and query processing
- Work with a simple conversational AI that can search academic papers

**Key Features:**
- `search_papers()` - Search arXiv for academic papers by topic
- `extract_info()` - Retrieve detailed information about specific papers
- Interactive chat loop with tool integration

### 🔧 Lesson 4: Creating an MCP Server (`L4.ipynb`)
**Building Your First MCP Server**
- Transform standalone tools into a proper MCP server using FastMCP
- Learn the difference between low-level and high-level MCP implementations
- Use `stdio` transport for local server communication
- Test your server with the MCP Inspector

**Key Concepts:**
- FastMCP server initialization with `@mcp.tool()` decorators
- Automatic schema generation from type hints and docstrings
- Server testing and debugging with MCP Inspector

### 🔗 Lesson 5: Creating an MCP Client (`L5.ipynb`)
**Making Your Chatbot MCP-Compatible**
- Convert the chatbot to use MCP client architecture
- Implement proper client-server communication
- Learn about client sessions and tool invocation through MCP
- Understand the separation of concerns between client and server

**Key Components:**
- `MCP_ChatBot` class with client session management
- Tool discovery and invocation through MCP protocol
- Asynchronous communication patterns

### 🌐 Lesson 6: Connecting to Reference Servers (`L6.ipynb`)
**Extending Capabilities with External Servers**
- Connect to multiple MCP servers simultaneously
- Integrate official MCP servers (filesystem, fetch)
- Learn about server configuration management
- Handle multiple tool namespaces and routing

**Integrated Servers:**
- **Filesystem Server** - File and directory operations
- **Fetch Server** - Web content retrieval and markdown conversion
- **Research Server** - Your custom arXiv paper search server

### 📋 Lesson 7: Adding Prompts & Resources (`L7.ipynb`)
**Advanced MCP Features**
- Implement MCP resources for read-only data exposure
- Create prompt templates for structured AI interactions
- Learn about static and dynamic resource URIs
- Add slash commands and @ syntax for resource access

**New Features:**
- **Resources**: Access paper collections and topic folders
- **Prompts**: Template-based research query generation
- **Enhanced UI**: `/prompts`, `@folders`, `@topic` commands

### 🚀 Lesson 9: Remote Server Deployment (`L9.ipynb`)
**Production-Ready MCP Servers**
- Create remote MCP servers using SSE (Server-Sent Events) transport
- Learn about stateful vs stateless server architectures
- Deploy servers to cloud platforms (Render.com)
- Understand the differences between local and remote server patterns

**Deployment Options:**
- **SSE Transport** - Real-time server communication
- **Streamable HTTP** - RESTful server architecture
- **Cloud Deployment** - Production hosting strategies

## Getting Started

### Prerequisites
- Python 3.12 or higher
- Node.js (for MCP Inspector and some reference servers)
- uv package manager (recommended)

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd mcp-ipynb
```

2. **Set up the environment**
```bash
# Using uv (recommended)
uv venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate
uv pip install -r requirements.txt

# Or using pip
pip install -r requirements.txt
```

3. **Configure environment variables**
Create a `.env` file with your Anthropic API key:
```
ANTHROPIC_API_KEY=your_api_key_here
```

4. **Start Jupyter**
```bash
# Using the provided script
./start_jupyter.sh

# Or manually
jupyter lab
```

## Project Structure

```
mcp-ipynb/
├── L3.ipynb              # Basic chatbot with tools
├── L4.ipynb              # MCP server creation
├── L5.ipynb              # MCP client implementation
├── L6.ipynb              # Multiple server integration
├── L7.ipynb              # Prompts and resources
├── L9.ipynb              # Remote server deployment
├── main.py               # Main application entry point
├── mcp_project/          # MCP server implementations
│   └── research_server.py
├── papers/               # Generated paper data
│   ├── computers/
│   └── model_context_protocol_mcp/
├── images/               # Course diagrams and screenshots
├── requirements.txt      # Python dependencies
├── pyproject.toml        # Project configuration
└── start_jupyter.sh      # Jupyter startup script
```

## Key Technologies

- **[Anthropic Claude](https://www.anthropic.com/)** - AI model for natural language processing
- **[FastMCP](https://github.com/jlowin/fastmcp)** - High-level MCP server framework
- **[arXiv API](https://arxiv.org/help/api)** - Academic paper search and retrieval
- **[MCP Python SDK](https://github.com/modelcontextprotocol/python-sdk)** - Official MCP implementation
- **[MCP Inspector](https://github.com/modelcontextprotocol/inspector)** - Server testing and debugging tool

## Learning Objectives

By completing this course, you will:

1. **Understand MCP Architecture** - Learn the core concepts of the Model Context Protocol
2. **Build MCP Servers** - Create servers that expose tools, resources, and prompts
3. **Implement MCP Clients** - Develop applications that consume MCP services
4. **Handle Multiple Servers** - Integrate and manage multiple MCP servers
5. **Deploy Production Servers** - Create and deploy remote MCP servers
6. **Use Advanced Features** - Implement resources, prompts, and complex tool workflows

## Use Cases

The patterns taught in this course enable:

- **Research Assistants** - AI agents that can search and analyze academic literature
- **Development Tools** - AI-powered code analysis and generation with file system access
- **Content Aggregators** - Systems that fetch and process web content
- **Document Processors** - Tools that read, analyze, and generate reports
- **Multi-Service Integrations** - Applications connecting multiple specialized AI services

## Troubleshooting

### Common Issues

1. **Environment Setup**
   - Ensure Python 3.12+ is installed
   - Verify `uv` is available or use pip as alternative
   - Check that Node.js is installed for MCP Inspector

2. **API Keys**
   - Verify your Anthropic API key is correctly set in `.env`
   - Ensure you have sufficient API credits

3. **Port Conflicts**
   - Default ports: Jupyter (8888), MCP Inspector (6277), Remote servers (8001)
   - Modify ports in configuration if conflicts occur

### Getting Help

- Check the individual notebook cells for detailed instructions
- Review the MCP documentation: https://modelcontextprotocol.io/
- Examine the example servers in the MCP repository

## Contributing

This is a learning repository. If you find issues or have improvements:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This project is for educational purposes. Please check individual dependencies for their respective licenses.

## Resources

- [Model Context Protocol Documentation](https://modelcontextprotocol.io/)
- [MCP Python SDK](https://github.com/modelcontextprotocol/python-sdk)
- [FastMCP Framework](https://github.com/jlowin/fastmcp)
- [Official MCP Servers](https://github.com/modelcontextprotocol/servers)
- [Anthropic Claude API](https://docs.anthropic.com/)

---

**Note**: This course uses real API services (Anthropic Claude, arXiv). Be mindful of rate limits and costs when running the examples extensively.
