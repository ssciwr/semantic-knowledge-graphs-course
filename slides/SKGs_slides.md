---
marp: true
footer: 'Ulusoy, 01/2027'
paginate: true
style: |
  :root { --title-color: #23395d; --side-margin: 50px; }
  section {
    background-image: url('assets/Logo_SSC_4c.png');
    background-repeat: no-repeat;
    background-position: top 20px right 20px;
    background-size: 100px auto;
    justify-content: flex-start;
    padding-top: 140px;
    padding-left: var(--side-margin);
    padding-right: var(--side-margin);
  }
  h1 { color: var(--title-color); font-size: 1.3em; margin: 0; }
  section:not(.title) > h1 {
    position: absolute;
    top: 40px;
    left: var(--side-margin);
    right: 140px;
  }
  em { color: var(--title-color); }
  img[alt~='center'] {
    display: block;
    margin-left: auto;
    margin-right: auto;
  }
  img[alt~='right'] {
    float: right;
    margin-left: 1em;
  }
  section.title {
    background-image: url('assets/logoleiste_SSC.png');
    background-size: auto 80px;
    justify-content: center;
    text-align: center;
  }
  section.title h1 { font-size: 1.6em; margin-bottom: 0.6em; }
  section.title p { margin: 0.2em 0; }
  section.title strong { color: var(--title-color); }
  section.cols {
    display: grid;
    grid-template-columns: 1fr 1fr;
    grid-template-rows: repeat(6, auto) 1fr;
    column-gap: 40px;
  }
  section.cols.wide-right { grid-template-columns: 2fr 3fr; }
  section.cols > :not(header):not(footer) { margin-top: 0; }
  section.cols > p:has(img) { grid-column: 1; grid-row: 1 / -1; align-self: start; }
  section.cols > p:has(img) img { max-width: 100%; }
  section.cols > p:has(img) img:not([style]) { width: 100%; }
  section.cols > :not(h1):not(p:has(img)):not(header):not(footer) { grid-column: 2; }
  /* reverse: text before the first image goes left; the image and everything after it stack on the right */
  section.cols.reverse > :not(h1):not(p:has(img)):not(header):not(footer) { grid-column: 1; }
  section.cols.reverse > p:has(img) { grid-column: 2; grid-row: auto; }
  section.cols.reverse > p:has(img) ~ :not(h1):not(header):not(footer) { grid-column: 2; }
  section.cols.reverse > h1 + :not(p:has(img)):has(+ p > img) { grid-row: 1 / -1; }
  section.cols.reverse > p:has(img):not(p:has(img) ~ *):is(:last-child, :has(+ footer)) { grid-row: 1 / -1; }
  section.cols.intro > h1 + p { grid-column: 1 / -1; grid-row: 1; align-self: start; }
  section.cols.intro > p:has(img) ~ p:has(img) { grid-row: 2 / -1; }
  .two { display: grid; grid-template-columns: 1fr 1fr; column-gap: 40px; align-items: start; }
  .two img { max-width: 100%; }
  .small { font-size: 0.85em; line-height: 1.3; }
  .small p { margin: 0; }

---

<!-- _class: title -->
<!-- _footer: '' -->
<!-- _paginate: false -->

# Semantic Knowledge Graphs for Reasoning and Linked Data

**Inga Ulusoy**
Scientific Software Center, Heidelberg University

<!-- Many data-driven approaches in the sciences benefit from knowledge graph representations, for example including prior knowledge in biomedical applications about genes, proteins, or diseases. Semantic knowledge graphs break down data silos by connecting heterogeneous data through shared meaning, enabling higher-order relationships and insights across disconnected sources. To meet the needs of broad user communities, the BioCypher framework provides an ETL layer that transforms heterogeneous,
unstructured data from multiple sources into semantically enriched knowledge graphs, guided by a predefined schema and ontology. In combination with OntoWeaver, the
framework also allows higher-level information fusion. -->

---

# Overview

<div class="small">

1. About data and data formats
<!--Unstructured data, structured data, relational data, graph data, metadata, linked data
CSV, JSON, identifiers, metadata, relationships between data entities -->
2. About knowledge graphs
<!-- From a graph to a knowledge graph, semantic layer, ontologies, semantic knowledge graphs (SKGs)
RDF, ontologies, SPARQL, or knowledge graphs -->
3. Working with SKGs
<!-- Data formats, loading SKGs, displaying SKGs, querying SKGs, cypher language -->
4. Building SKGs
<!-- Data source, data schema, ontology -->
5. Enhancing AI systems with SKGs  
<!-- An identifier without an SKG, how to integrate SKGs, an identifier with an SKG, evaluating the result: When and when not to use an SKG? -->
6. Examples of SKGs in AI applications
<!-- something -->
7. Summary

</div>

---

# About data and data formats

- Unstructured data: Information not readily accessible

<div data-marpit-fragment>

![center](assets/unstructured-data.svg)

</div>

<div data-marpit-fragment>

&rArr; The content is not machine-interpretable

</div>

<div data-marpit-fragment>

```
TXT, DOCX, PDF, JPEG, PNG, TIFF, BMP, MP3, WAV, FLAC, MP4, AVI, MOV, MKV
```

</div>

---

# About data and data formats

- Semi-structured data: Data is organized by keys and tags without a fixed schema

<div data-marpit-fragment>

![center](assets/semi-structured-data.svg)

</div>

<div data-marpit-fragment>

&rArr; Structure is machine-readable but fields can vary and have no defined meaning

</div>

<div data-marpit-fragment>

```
JSON, XML
```

</div>

---

# About data and data formats

- Structured data: Data is organized according to a defined *schema*

<div data-marpit-fragment>

![center](assets/structured-data.svg)

</div>

<div data-marpit-fragment>

&rArr; Fields and types are machine-readable, but their meaning is not

</div>

<div data-marpit-fragment>

```
CSV, TSV, XLSX, relational databases (SQL), HDF5, NetCDF
```

</div>

<!--CSV and TSV have columns but don't store types or a schema; the reader has to infer or document them = metadata -->

---

# About data and data formats

- Relational data: Structured data in tables with relationships between the tables (linked keys)

<div data-marpit-fragment>

![center](assets/relational-data.svg)

</div>

<div data-marpit-fragment>

&rArr; Links between tables machine-readable, but their meaning is not

</div>

<div data-marpit-fragment>

```
PostgreSQL, MySQL and SQLite databases
```
</div>

---

# About data and data formats

- Graph data:

---

# About data and data formats

- Metadata

---

# About data and data formats

- Linked data

---


<!-- _class: cols -->

# Linked open data

![](assets/5-star_deployment_scheme_for_Open_Data.png)

- ★ Available on the web under an open license: ie. `pdf`
- ★★ Machine-readable, structured data: e.g. `spreadsheet`
- ★★★ Non-proprietary, open formats: e.g. `csv`
- ★★★★ URIs to identify things: use URIs, `rdf`
- ★★★★★ Linked to other data for context: e.g. `rdf`

<!-- _footer: 'Ulusoy, 10/2026 · Image: M. Hausenblas, J. G. Kim, five-star Linked Open Data rating system by T. Berners-Lee, [5stardata.info](http://5stardata.info/en/), CC0, via [Wikimedia Commons](https://commons.wikimedia.org/w/index.php?curid=64408651)' -->

---

<!-- _class: cols reverse-->

# Knowledge encoded in a graph

Biology for example is full of relationships:

This protein binds to this receptor, this neurotransmitter is taken up by this transporter, this DNA sequence regulates the expression of this gene...

Graphs are natural ways to express that.

![height=330px](assets/12.png)


---

<!-- _class: cols -->

# Example: CROssBARv2, a unified biomedical knowledge graph 


![height:520px](assets/crossbar_workflow.png)

- over 2,7M nodes / 12,7M relationships / 14 node types (proteins, genes, drugs, diseases, pathways, phenotypes, side effects) / 51 unique edge types
- Consolidates data using standardized ontologies, rich metadata, and vector embeddings

<div class="small">

![height:80px right](assets/crossbar.svg)
CROssBARv2, Şen et al. · doi: 10.64898/2026.04.12.718028 · https://github.com/HUBioDataLab/CROssBARv2

</div>

---
# CROssBAR-LLM: Natural-language queries into a SKG


![height:500px](assets/crossbar-llm.png)

<!-- _footer: 'Ulusoy, 10/2026 · https://crossbarv2.hubiodatalab.com/llm ' -->

---
# When are semantic knowledge graphs useful?



![height:500px](assets/semantic_knowledge_graph_people.png)
<!--
Graph: connects Alice, Heidelberg, the sensor, and the measurement.
Semantic layer: knows that Asthma is a Respiratory Disease.
Semantic knowledge graph: therefore allows the query to find Alice even though her record only says “Asthma.”!-->

---
<!-- _class: cols reverse -->

# Climbing the ladder from isolated to linked data

- integrate heterogeneous sources: **global knowledge**
- harmonize terminology: **semantic layer**
- resolve overlapping/conflicting information: **information fusion**
- build the semantic knowlege graph: **BioCypher**

![height:300px](assets/modularity-biocypher.png)

---
<!-- _class: cols reverse -->

# Building the graph with BioCypher ...

- the process with BioCypher requires the user to: 
  &#10003; obtain data
  &#10003; write schema 
  &#10003; link ontology 
  &#10003; write adapter code that emits tuples
  &#10003; run BioCypher

![height:300px](assets/graphical-abstract-biocypher.png)

---
<!-- _class: cols reverse -->

# ... requires technical expertise

- the process with BioCypher: 
  &#10003; obtain data
  &#10003; write schema 
  &#10003; link ontology 
  &#10003; write adapter code that emits tuples
  &#10003; run BioCypher
- quite hard for a standard user!

![height:320px](assets/schema-yaml.png)
![height:220px](assets/adapter-code.png)

---
# Usability and agentic integration: The BioCypher MCP

<div class="two">
<div>

User &rarr; Agent &rarr; BioCypher MCP &rarr; BioCypher

![height:330px](assets/agent-plus-mcp.png)

</div>
<div>

`schema guidance` · `adapter creation` · `validation` · `implementation guidance`

![height:110px](assets/biocypher-mcp.png)

The BioCypher MCP lets an agent guide and execute the BioCypher workflow for the researcher.

</div>
</div>




---

# BioCypher Agentic workspace

![height:550px](assets/agentic-workspace-screenshot.png)

---

# BioCypher Agentic workspace: Adapter creation without installation

<video src="assets/agentic-workspace-demo.mp4" controls width="900" autoplay muted loop poster="assets/biocypher-agentic-workspace-thumbnail.png" style="display:block;margin:auto"></video>

---

# Agentic workspace: Data flow

![height:530px](assets/workspace-data-flow-small.svg)

---

# Agentic workspace: Data flow

* User provides API key
* Key is sent to agent once and not retained in memory or logs
* User sends chat message
* Agent sends response and requests tool calls
* Tool calls to BioCypher MCP, results truncated and sent back
* Everything happens in session workspace; Anthropic can be switched out for locally running backend / another provider
---

# Agentic workspace: Architecture

![height:530px](assets/workspace-architecture.png)

---

<!-- _class: cols wide-right -->
# Agentic workspace: Backend and agent

![height:330px](assets/workspace-architecture-workspace-core.png)

<div class="small">

* The session: private workspace
* The agent loop: 
  * Agent only suggests actions
  * Server carries out each action and reports result to model
* Two kinds of tools:
  * BioCypher tools via MCP: "The expert"
  * Workspace tools: reading and writing files, and running commands, in the user's own folder
* The model has no memory so the conversation is truncated and retained
  * Every step sends the whole conversation to the model
  * Long tool outputs are shortened before the model sees them, long sessions cost more
  * A failing step is removed from the conversation not to confuse the model
* Step by step, can be stopped anytime: Session works on one request at a time

</div>

---

<!-- _class: cols wide-right -->

# Agentic workspace: API

![height:280px](assets/workspace-architecture-api.png)

<div class="small">

 * start / end a session
 * hand over API key
 * send a message or stop
 * live, continuous connection 
 * browse/preview files, download everything as a zip
* Two checks happen on every request:
  * GitHub sign-in
  * session token
  * so no one else can open your workspace
* Size limits on messages, keys, file previews
* At most 3 sessions per person
* No internal details (filesystem, tokens) leaked through error messages
* Shared server with BioCypher components registry

</div>

---

<!-- _class: cols -->

# Agentic workspace: Frontend

![height:300px](assets/agentic-workspace-screenshot.png)

<div class="small">

* No installation necessary, all runs in the browser
* Three panes, one workflow
  * Chat: user describes what they want, and the agent answers and asks questions
  * File tree: the folder the agent works in; it fills up as the agent writes code
  * Preview: click a file to read what was generated
* You see the agent's work as it happens and not only in the end
* API key goes into its own masked field and is not saved in the browser
* User controls the process: stop, retry, download
* If connection drops, the page will reconnect and catch up

</div>

---

<!-- _class: cols wide-right -->

# Agentic workspace: Security - is it safe to let an AI run code on a server? 

![height:430px](assets/workspace-architecture-security.png)

<div class="small">

* Use a sandbox: assume any command could be harmful, and limit what it can reach.
* The containment layers starting from the outside:
  * The whole server runs separated from the host machine in a **container**
  * The agent's commands run as a separate, **low-privilege account**, only in the workspace folder
  * Commands get only a minimal set of settings
  * Time limit per command (10 min), cap on output size
  * Clean-up after session end: runaway processes are stopped, workspace deleted
* Items to work on:
  * Currently sessions share one restricted account
  * Network access is open
  * No disk quota per workspace.
  * &rarr; Workspace currently not public
  
</div>

---

<!-- _class: cols -->

# Examples: Generated with the agentic workspace

![height:530px](assets/social-media-sentiment-graph.png)

Social media sentiment graph: 

* Connect user, post, emotion, and hashtag
* Here example of tags that are connected with a positive emotion, together with their regions

<div class="small">

Created by Yasamin Fazeli

</div>

---

<!-- _class: cols -->

# Examples: Generated with the agentic workspace

![height:430px](assets/numismatics_graph_visualisation.svg)

Numismatics semantic knowledge graph:
* Different symbols are linked to an overarching concept
* Identify and relate antique coins

---

<!-- _class: cols -->

# Examples of BioCypher use cases

![height:500px](assets/omnipath-graph.png)


Omnipath knowledge graph:

Omnipath is a database of molecular biology prior knowledge developed in Saez Lab and Korcsmaros Lab. It combines data from more than 100 resources.

<div class="small">

Omnipath adapter https://github.com/biocypher/omnipath-secondary-adapter

</div>

---

<!-- _class: cols -->

# Examples of BioCypher use cases

![height:400px](assets/igvf-overview.png)

Impact of Genomic Variation on Function (IGVF) adapter,  nearly 3 billion nodes and over 7.5 billion edges

<div class="small">

https://catalog.igvf.org/, https://github.com/IGVF-DACC/igvf-catalog

</div>

---

# Examples of BioCypher use cases

![height:400px](assets/iggyTop.webp)

IggyTop: Adapter combining 9 resources for immune receptor–epitope interactions

<div class="small">

https://github.com/biocypher/iggytop

</div>

---

# Summary

* Linked data and semantic knowledge graphs are valuable but challenging to create
* A knowledge graph is a "living" object and subject to iterative optimization
* An automatized process is possible via BioCypher
* An MCP can provide the needed expert tools to researchers
* An agentic workspace can go even further and support researchers without the need to install anything
* Such workspace provides a reproducible framework for sustainable research
* Security and session handling is complex but feasible

---

# Thank you for your attention!

<div class="two">
<div>

We gratefully acknowledge financial support through the DFG, project number 528753569.

![height:100px](assets/dfg_logo_schriftzug_blau_foerderung_de.png)
</div>
<div>

Website: [ssc.uni-heidelberg.de]()

Email: ssc@uni-heidelberg.de 

![height:300px](assets/SSC-group.jpg)
</div>
</div>
