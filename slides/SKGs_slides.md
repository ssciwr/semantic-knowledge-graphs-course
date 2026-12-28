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
  /* section name above the slide title, set with the header directive at the start of each section */
  header {
    top: 14px;
    left: var(--side-margin);
    right: 140px;
    font-size: 0.6em;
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
  /* section dividers: the overview with the current section in bold, all others greyed out */
  section.toc li { color: #a3adbb; }
  section.toc li + li { margin-top: 0.65em; } /* same spacing as on the overview slide */
  section.toc li:has(strong), section.toc li strong { color: var(--title-color); }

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

# Learning goals

After the course, you will be able to

- **Understand** concepts of knowledge graphs, semantic knowledge graphs (SKGs), linked data, ontologies, and their relations
- **Identify and model** entities and relationships, as well as semantic concepts
- **Use** ontologies and controlled vocabularies to provide shared, machine-interpretable meaning to data
- **Transform** relational data into a knowledge graph, and develop or use data adapters to map the data according to an ontology
- **Assess** the benefits and limitations of SKGs for integrating and reusing research data and different use cases

<!-- We come back to these goals on the summary slide. Question to the audience: which goal matters most to you, and do you have your own data in mind? -->

---

<!-- _class: toc -->
<!-- header: '1 · About data and data formats' -->
<!-- _header: '' -->

# Overview

<div class="small">

1. **About data and data formats**
2. About knowledge graphs
3. Working with SKGs
4. Building SKGs
5. Enhancing AI systems with SKGs
6. Examples of SKGs in AI applications
7. Summary

</div>

<!-- 1. Unstructured data, structured data, relational data, graph data, metadata, linked data; CSV, JSON, identifiers, metadata, relationships between data entities
2. From a graph to a knowledge graph, semantic layer, ontologies, semantic knowledge graphs (SKGs)
3. Data formats, loading SKGs, displaying SKGs, exploring SKGs, cypher language, querying SKGs, using the semantic layer in queries, quality and provenance, hands-on
4. Data source, data schema, ontology
5. An identifier without an SKG, how to integrate SKGs, an identifier with an SKG, evaluating the result: When and when not to use an SKG?
6. Examples from different fields -->

---

# Unstructured data: information not readily accessible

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

# Semi-structured data: keys and tags, no fixed schema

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

# Structured data: organized according to a defined *schema*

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

# Relational data: tables linked by keys

- Structured data in tables with relationships between the tables

<div data-marpit-fragment>

![center](assets/relational-data.svg)

</div>

<div data-marpit-fragment>

&rArr; Links between tables are machine-readable, but their meaning is not

</div>

<div data-marpit-fragment>

```
PostgreSQL, MySQL and SQLite databases
```
</div>

---

# Graph data: entities as nodes, relationships as edges

<div data-marpit-fragment>

![center](assets/graph-data.svg)

</div>

<div data-marpit-fragment>

&rArr; Relationships are explicit and machine-readable, but their meaning is not necessarily defined

</div>

<div data-marpit-fragment>

```
GraphML, Turtle (TTL), JSON-LD, RDF/XML (RDF, OWL)
```
</div>

---

# Metadata: data describing other data

- Describes content, structure, meaning, origin, context

<div data-marpit-fragment>

![center](assets/metadata.svg)

</div>

<div data-marpit-fragment>

&rArr; Metadata adds meaning to the data and can be machine-interpretable if using shared vocabulary

</div>

<div data-marpit-fragment>

```
Dublin Core, DataCite (XML, JSON), Croissant (JSON-LD), CITATION.cff (YAML), TEI header (XML)
```
</div>

---

# Linked data: connected across datasets on the web

- Uses standardized identifiers (URIs) and vocabularies

<div data-marpit-fragment>

![center](assets/linked-data.svg)

</div>

<div data-marpit-fragment>

&rArr; Relationships and their meaning are machine-readable

</div>

<div data-marpit-fragment>

```
TTL, RDF/XML, JSON-LD
```
</div>

---


<!-- _class: cols -->

# Linked open data

![](assets/5-star_deployment_scheme_for_Open_Data.png)

- ★ Available on the web under an open license: OL (open license)
- ★★ Machine-readable, structured data: RE (machine-readable)
- ★★★ Non-proprietary, open formats: OF (open format)
- ★★★★ URIs to identify things: URI (uniform resource identifier)
- ★★★★★ Linked to other data for context: LD (linked data)

<!-- Five-star rating system by T. Berners-Lee. Linked data = how data is connected; open data = who may use it. Linked open data is both. Linked data can be closed, e.g. an internal hospital graph. Research data: csv on Zenodo with a CC BY license = 3 stars -->

<!-- _footer: 'Ulusoy, 01/2027 · Image: M. Hausenblas, J. G. Kim, [5stardata.info](http://5stardata.info/en/), CC0, via [Wikimedia Commons](https://commons.wikimedia.org/w/index.php?curid=64408651)' -->

---

<!-- _class: toc -->
<!-- header: '2 · About knowledge graphs' -->
<!-- _header: '' -->

# Overview

<div class="small">

1. About data and data formats
2. **About knowledge graphs**
3. Working with SKGs
4. Building SKGs
5. Enhancing AI systems with SKGs
6. Examples of SKGs in AI applications
7. Summary

</div>

---

<!-- _class: cols reverse-->

# Knowledge encoded in a graph

Biology for example is full of relationships:

This protein binds to this receptor, this neurotransmitter is taken up by this transporter, this DNA sequence regulates the expression of this gene...

Graphs are natural ways to express that.

![height=330px](assets/12.png)


---

# A plain graph: only nodes and edges

- No names or types

<div data-marpit-fragment>

![center](assets/simple-graph.svg)

</div>

<div data-marpit-fragment>

&rArr; Shows what is connected, but not what it is or why (*data only*)

</div>

---

# A knowledge graph: typed things, named relationships

- Nodes are real things with a type, edges are named, directed relationships

<div data-marpit-fragment>

![center](assets/knowledge-graph.svg)

</div>

<div data-marpit-fragment>

&rArr; Each edge states a fact, but to a machine the names are still only text
&rArr; Stores **knowledge** in the form of a graph (*data + information*)

</div>

---

# Combining statements to draw conclusions

- Each edge is a statement about the world, and statements can be combined

<div data-marpit-fragment>

![center](assets/why-knowledge-graph.svg)

</div>

<div data-marpit-fragment>

&rArr; We can draw this conclusion, but a machine needs the semantic layer to do so
&rArr; "things, not strings" (Google): search for the real-world thing, not just the matching text, builds on semantic networks in AI and the Semantic Web
</div>

---

# The semantic layer: what the data means

- Describes what the types and relationships in the data mean

<div data-marpit-fragment>

![center](assets/semantic-layer.svg)

</div>

<div data-marpit-fragment>

&rArr; Machines can use the meaning: combine sources and find facts nobody entered

</div>

<!-- Two layers: the data stays as it is, the layer on top says what it means (Ada is a person, London is a city, a city is a place). Shared meaning: three sources use three names for the same relationship; mapping them to one shared term makes them compatible. Better answers: the data says Ada and Alan were born in London, and London is in the UK, but nothing says they were born in the UK. The semantic layer adds the rule that born_in and located_in can be combined. How this is written down formally: the ontology, next slide. -->

---

# The ontology: a formal definition of a domain

- Defines the types, relationships and rules

<div data-marpit-fragment>

![center](assets/ontology.svg)

</div>

<div data-marpit-fragment>

&rArr; The meaning is written down once, in a language machines can reason with
&rArr; Separate from data and information

</div>

<div data-marpit-fragment>

```
RDFS, OWL, OBO; e.g. Gene Ontology, Biolink Model
```

</div>

<!-- The ontology is the part of the semantic layer that defines the meaning formally. It contains no data: no Ada, no London, only what persons and places are in general. Classes: is_a forms a hierarchy, so whatever holds for a place also holds for a city. Relationships: born_in goes from a person to a place. Rules: this one gives Ada born_in UK. In practice: reuse an existing ontology before writing your own. -->

---

# Ontology example: *mitochondrion* in the Gene Ontology

<div data-marpit-fragment>

![center](assets/ontology-file.svg)

</div>

<div data-marpit-fragment>

&rArr; A text file that people and machines can read, with a stable ID for every term

</div>

<!-- Excerpt, shortened: the real entry also has synonyms, cross-references and a longer definition. Everything after "!" is a comment for people; machines only use the ID. Class: a mitochondrion is an organelle. Relationship: it is part of the cytoplasm. Rule: part_of is transitive. In GO the cytoplasm is part_of "intracellular anatomical structure" (GO:0005622), the inside of the cell, so a mitochondrion is part of that too, although its entry does not say so. Same idea as born_in and located_in. No data in here: which proteins sit in the mitochondrion is stored separately, as annotations. -->

<!-- _footer: 'Ulusoy, 01/2027 · Gene Ontology, release 2026-07-26, excerpt shortened, [geneontology.org](https://geneontology.org), CC BY 4.0' -->

---

# Ontology example: *cities* and *birthplaces* in schema.org

<div data-marpit-fragment>

![center](assets/ontology-file-schema-org.svg)

</div>

<div data-marpit-fragment>

&rArr; Same building blocks in another file format: Turtle, with a URI for every term

</div>

<!-- Excerpt, shortened: the real entries have more lines, e.g. labels and links to equivalent terms in other ontologies. Class: a city is an administrative area, and an administrative area is a place, so a city is a place, as in our own ontology. Relationship: birthPlace is the shared term from the semantic layer slide; it goes from a person to a place. Rule: if London is contained in the UK, the UK contains London. schema.org has no rule that combines birthPlace and containedInPlace, so for "born in the UK" we would have to add our own. Compared with GO: schema.org is broad and shallow and often called a vocabulary; GO is deep and covers one domain. -->

<!-- _footer: 'Ulusoy, 01/2027 · [schemaorg-current-https.ttl](https://schema.org/version/latest/schemaorg-current-https.ttl), accessed 2026-12-16, excerpt shortened' -->

---

# Ontology in use: describing a dataset with Croissant

- Croissant describes what the columns of `persons.csv` mean

<div data-marpit-fragment>

![center](assets/ontology-in-use-croissant.svg)

</div>

<div data-marpit-fragment>

&rArr; The CSV stays as it is, the meaning is added in a separate file

</div>

<!-- Croissant is not a domain ontology like GO. It is a metadata format with a small vocabulary of its own for datasets, files and columns (prefix cr), and it takes the rest from schema.org (prefix sc, the same terms as schema: on the slides before). Class: every row of the table is a person. Column: city contains text. Meaning: city is the birthplace, not the place of residence; this is the mapping from the semantic layer slide, written as a file. Shortened: a real Croissant file also has the dataset description, the other columns, and where each column comes from. It does not turn the CSV into a graph. The BioCypher schema file later does a similar job: it maps input data to ontology terms. -->

<!-- _footer: 'Ulusoy, 01/2027 · Own example, shortened, based on the [Croissant 1.0 specification](https://docs.mlcommons.org/croissant/docs/croissant-spec.html)' -->

---

# Semantic knowledge graph (SKG)

- A knowledge graph combined with a semantic layer

<div data-marpit-fragment>

![center](assets/semantic-knowledge-graph.svg)

</div>

<div data-marpit-fragment>

&rArr; Answers can include facts that follow from the data, if the rule is applied

</div>

<!-- Knowledge graph: the facts, as in nodes.csv and edges.csv. Semantic layer: what the types and relationships mean, written down in an ontology. Together: every node is linked to its class, and the rule is applied to the facts. The dashed edge is new: Ada born_in UK is not in the data, it follows from it. This is the conclusion we drew ourselves on the slide "Combining statements to draw conclusions"; now the machine can draw it, if the rule is applied: by a reasoner (RDF), or written into the query (Neo4j, section 3). In practice the nodes also carry shared identifiers such as wd:Q84, so that the graph can be connected to other sources. -->

---

# Example: one question, many sources



![height:500px](assets/semantic_knowledge_graph_people.png)
<!--
Graph: connects Alice, Heidelberg, the sensor, and the measurement.
Semantic layer: knows that Asthma is a Respiratory Disease.
Semantic knowledge graph: therefore allows the query to find Alice even though her record only says “Asthma.”!-->

---

# SKGs connect data from many sources

- Useful when data is spread over many sources and the connections matter

<div data-marpit-fragment>

![center](assets/skg-uses.svg)

</div>

<div data-marpit-fragment>

&rArr; Worth the effort for diverse, connected data; a single table needs no graph

</div>

<!-- Combine sources: shared identifiers and terms let separate datasets become one graph that can be queried as a whole. Suggest new links: a drug inhibits a protein, the protein is involved in a disease, so the drug may be worth testing. This is a hypothesis, not a fact, unlike Ada born_in UK, which follows from a rule. Ground AI answers: the language model looks facts up in the graph instead of relying on memory, and can name the source; it can still make mistakes, e.g. write a wrong query. When not: one simple table, no shared terms needed, or nobody to maintain the graph. -->

---

# RDF or property graph?

- Two ways to build a knowledge graph

<div data-marpit-fragment>

![center](assets/rdf-vs-property-graph.svg)

</div>

<div data-marpit-fragment>

&rArr; RDF: sharing and reasoning across sources; property graph: querying and analysis

</div>

<!-- Same facts in both: Ada was born in 1815 in London. RDF: everything is a triple, also the birth year, and names are URIs, so other sources can link to them. Property graph: nodes and edges carry their own key-value pairs; here the edge says where the fact comes from. That is easy in a property graph and takes extra triples in basic RDF. Comparison: typical use, not strict limits. A property graph can store URIs as IDs, and Neo4j can be extended to work with RDF. Rules: in RDF a reasoner can apply the ontology; in Neo4j we write the steps into the Cypher query, so Ada born_in UK does not appear by itself. In this course: property graph, with networkx for everyone and Neo4j with Cypher as an option. -->

---

<!-- _class: cols -->

# Example: CROssBARv2, a biomedical knowledge graph 


![height:520px](assets/crossbar_workflow.png)

- over 2.7M nodes / 12.7M relationships / 14 node types (proteins, genes, drugs, diseases, pathways, phenotypes, side effects) / 51 unique edge types
- Consolidates data using standardized ontologies, rich metadata, and vector embeddings

<div class="small">

![height:80px right](assets/crossbar.svg)
CROssBARv2, Şen et al. · doi: 10.64898/2026.04.12.718028 · https://github.com/HUBioDataLab/CROssBARv2

</div>

---
# CROssBAR-LLM: Natural-language queries into an SKG


![height:500px](assets/crossbar-llm.png)

<!-- _footer: 'Ulusoy, 01/2027 · https://crossbarv2.hubiodatalab.com/llm ' -->

---
<!-- _class: cols reverse -->

# Climbing the ladder from isolated to linked data

- integrate heterogeneous sources: **global knowledge**
- harmonize terminology: **semantic layer**
- resolve overlapping/conflicting information: **information fusion**
- build the semantic knowledge graph: **BioCypher**

![height:300px](assets/modularity-biocypher.png)

---

<!-- _class: toc -->
<!-- header: '3 · Working with SKGs' -->
<!-- _header: '' -->

# Overview

<div class="small">

1. About data and data formats
2. About knowledge graphs
3. **Working with SKGs**
4. Building SKGs
5. Enhancing AI systems with SKGs
6. Examples of SKGs in AI applications
7. Summary

</div>

---

# Data formats for SKGs: one fact, three formats

<div data-marpit-fragment>

![center](assets/skg-data-formats.svg)

</div>

<div data-marpit-fragment>

&rArr; CSV: easy to create and load, but the meaning is defined elsewhere

</div>

<div data-marpit-fragment>

&rArr; Turtle, JSON-LD (RDF): terms are URIs that link to their meaning

</div>

<!-- All three say: Ada, a person, was born in London, a city. Colored: the terms that carry meaning. In the CSV they are only text, and a schema or ontology has to define them; in Turtle and JSON-LD they are URIs from schema.org. "..." = shortened: the prefixes in Turtle and the context in JSON-LD map the short names to full URIs. Turtle and JSON-LD are two ways to write the same RDF triples, so they can be converted into each other. From CSV to RDF we need a mapping: which column or value is which term? In BioCypher, the schema does this (section 4). When to use: CSV to load into networkx or Neo4j (hands-on), Turtle for ontologies and sharing, JSON-LD for web pages and metadata, e.g. Croissant. -->

---

# Loading SKGs: nodes first, then edges

<div data-marpit-fragment>

![center](assets/skg-loading.svg)

</div>

<div data-marpit-fragment>

&rArr; CSV: you decide what becomes a node, an edge or a property

</div>

<div data-marpit-fragment>

&rArr; RDF: the file already defines the triples, so loading is one line

</div>

<!-- networkx and Neo4j load the two CSV files from the previous slide, rdflib loads the Turtle or JSON-LD file. Why nodes first: edges refer to node IDs. If a node is missing, Neo4j silently skips the edge (MATCH finds nothing), networkx silently creates an empty node. Neo4j code is shortened: it needs one statement per node type and relationship type, the notebook loops over the types. CREATE makes duplicates if you load twice, MERGE avoids that; the notebook empties the database first. When to use: networkx for small graphs and algorithms, Neo4j for large graphs and Cypher, rdflib for RDF and SPARQL (not part of the hands-on). Loading does not check if the data is right, see the slide on quality and provenance. -->

---

# Displaying SKGs: show only what you need

<div data-marpit-fragment>

![center](assets/skg-displaying.svg)

</div>

<div data-marpit-fragment>

&rArr; Color by type: the picture shows what things are, not only the connections

</div>

<div data-marpit-fragment>

&rArr; Pictures are for exploring and explaining; answers come from queries

</div>

<div data-marpit-fragment>

```python
GraphWidget(graph=G)  # networkx
g.show_cypher("MATCH (s)-[r]->(t) RETURN s, r, t")  # Neo4j
```

</div>

<!-- Both code lines are from the notebook and use the yFiles widget; color by type is node_color_mapping there. Position and distance usually mean nothing: the layout algorithm sets them, so do not read closeness as similarity. Beyond a few hundred nodes a drawing is rarely readable: filter first, or show a summary of which types are connected by which relationships. The widget may send anonymized usage and graph data to its maker (see the how-to), so take care with sensitive data. -->

---

# Exploring an SKG: types, relationships, properties

<div data-marpit-fragment>

![center](assets/skg-exploring.svg)

</div>

<div data-marpit-fragment>

&rArr; Start with the overview, then look at single nodes

</div>

<div data-marpit-fragment>

&rArr; Queries need the exact names: `Gene` is not `gene`

</div>

<!-- This is the graph from the hands-on: 11 nodes, 11 relationships. Three questions to ask any graph you do not know yet. The middle picture is the most useful one: 11 relationships shrink to 4 patterns, and it stays readable for millions of nodes. Compare it with what you expect from the ontology: a missing or misspelled type or relationship shows up here first.
In Cypher:
Types: MATCH (n) RETURN labels(n)[0] AS type, count(*) AS count
Connections: MATCH (a)-[r]->(b) RETURN DISTINCT labels(a)[0], type(r), labels(b)[0]
or as a picture: CALL db.schema.visualization()
Properties: MATCH (n:Gene) RETURN n LIMIT 1
In networkx, the notebook counts the types with Counter. -->

---

# The Cypher query language: draw what you look for

<div data-marpit-fragment>

![center](assets/cypher-pattern.svg)

</div>

<div data-marpit-fragment>

&rArr; `( )` is a node, `[ ]` a relationship, `->` the direction

</div>

<div data-marpit-fragment>

&rArr; `Gene` is a type from the graph, `g` is a name you choose

</div>

<!-- Read the query aloud: find genes that are associated with a disease, keep those where the disease is called "Breast cancer", return the names of the genes. The pattern is one of the four from the previous slide. WHERE d.name = 'Breast cancer' and (d:Disease {name: 'Breast cancer'}) do the same, the notebook uses the second form. Most common mistakes: a reversed arrow or a misspelled name; both give an empty result, not an error. Cypher comes from Neo4j, the ISO standard GQL (2024) is closely based on it. The counterpart for RDF graphs is SPARQL. -->

---

# Querying SKGs: from question to pattern

<div data-marpit-fragment>

![center](assets/skg-querying.svg)

</div>

<div data-marpit-fragment>

&rArr; Longer question, longer path: no table joins needed

</div>

<div data-marpit-fragment>

&rArr; You only get what is stored: no gene is linked to `'Cancer'`

</div>

<!-- Let the audience say the path in words before showing the query: protein, encoded by a gene, associated with a disease. No protein is linked to a disease directly, the answer combines two facts. The arrow of "encodes" points left because we start at the protein; starting at the gene works as well. MDM2 is missing from the count because it has no disease in this graph; OPTIONAL MATCH would list it with 0. Last line: breast cancer is a cancer, but this query does not know that; the next slide shows how to use the semantic layer. -->

---

# Using the semantic layer in queries

- Which genes are associated with cancer?

<div data-marpit-fragment>

![center](assets/skg-semantic-query.svg)

</div>

<div data-marpit-fragment>

&rArr; This is reasoning: nobody entered the answer, it follows from data and a rule

</div>

<div data-marpit-fragment>

&rArr; Neo4j does not know the rule, so we write it into the query: `[:is_a*0..]`

</div>

<!-- Nobody entered "BRCA1 is associated with cancer". It follows from the data and the ontology together, and the conclusion is guaranteed if both are correct. A language model that "reasons" writes plausible steps, without this guarantee; we come back to this in section 5. The rule: is_a is transitive, so [:is_a*0..] follows any number of is_a steps. *0.. includes zero steps, so genes linked directly to Cancer would be found too; *1.. would miss them. An RDF store with reasoning can apply the rule by itself, because rdfs:subClassOf has a defined meaning there. Li-Fraumeni syndrome is not used here: MONDO classifies it as a hereditary neoplastic syndrome, not as a cancer. The answer depends on the ontology we choose. The notebook runs both queries. -->

---

# Combining SKGs: shared identifiers connect sources

<div data-marpit-fragment>

![center](assets/skg-combining.svg)

</div>

<div data-marpit-fragment>

&rArr; Names differ between sources, a standard identifier stays the same

</div>

<div data-marpit-fragment>

&rArr; New question possible: which protein is linked to Li-Fraumeni syndrome?

</div>

<!-- Source A knows the disease but no protein, source B knows the protein but no disease. Only the merged graph answers the question: p53.
Without the identifier, "TP53" and "p53 gene" stay two separate nodes, and the path from protein to disease does not exist. Matching by name is risky: names have synonyms, and gene and protein often share a name.
In Neo4j: MERGE (g:Gene {xref: row.xref}) reuses an existing node instead of creating a second one. In networkx: nx.compose(A, B) merges nodes with the same ID, so use the identifier as node ID.
To decide when merging: which name to keep, and what to do if the sources contradict each other. Keep the source on every edge, so it stays visible who said what.
If the sources use different identifier systems (e.g. HGNC and Ensembl), a mapping between them is needed.
In the hands-on, one node has no identifier: it could not be connected to another source. -->

---

# Hands-on: working with an SKG

- [hub.nfdi-jupyter.de/workshops/skg-course](https://hub.nfdi-jupyter.de/workshops/skg-course): `visualize_skg.ipynb`

![center](assets/hands-on-steps.svg)

&rArr; Run the cells in order, and try to predict each result first

&rArr; Two fields were left empty on purpose: can you find them?

<!-- The example graph has 3 genes, 3 proteins and 5 diseases.
Layout question in part A: hierarchic fits best. It follows the edge direction, so genes are above their proteins, and the is_a chains become vertical.
Participants may ask: (1) TP53 and MDM2 regulate each other, so one of the two arrows has to point upward. (2) "Cancer" is at the bottom, although ontologies are usually drawn with the general term at the top: is_a points from the specific to the general term. The layout direction can be switched to bottom-to-top.
Other layouts: organic shows clusters, but not the direction. Tree does not fit: the graph has a loop, and breast_cancer has two incoming edges. Circular and radial hide the layers.
Exercise part A: add CDKN1A and p21, show only the "encodes" edges, find the genes for hereditary neoplastic syndrome, look up a missing identifier.
Exercise part B: diseases linked to a gene that MDM2 regulates, then only those that are a cancer.
Warning for part B: the load cell deletes everything in the connected database, so use an empty one.
Common problems: a frozen widget (run its cell again); KeyError 'NEO4J_URI' (credentials not set); "Unable to retrieve routing information" (wrong address or paused instance).
The empty fields: the xref of the protein Mdm2 (UniProt:Q00987) and the source of "TP53 associated_with breast_cancer".
To discuss afterwards: which fields were empty, and how did you notice? This leads to the next slide. -->

---

# Checking an SKG: quality and provenance

<div data-marpit-fragment>

![center](assets/skg-checking.svg)

</div>

<div data-marpit-fragment>

&rArr; Provenance: every statement says where it comes from, so others can check it

</div>

<div data-marpit-fragment>

&rArr; No source does not mean wrong, it means nobody can check it

</div>

<!-- Start with the discussion: which two fields were empty, and how did you find them? The checks get harder from left to right.
Complete: the two empty fields from the hands-on.
Consistent: made-up example, our graph has no such error.
Correct: Q00938 is a real UniProt entry, but a protein of the foot-and-mouth disease virus. Two wrong digits, and Mdm2 is linked to the wrong protein; no check for empty fields notices that. Correct is Q00987.
The source has to support the statement itself, not just mention both nodes. If there is none, an empty field is more honest than a weak citation.
Useful provenance: database and entry, version or date, and how the statement was made (experiment, curated, predicted, AI-generated).
Rules can be written down formally: SHACL for RDF, constraints in Neo4j for some of them. -->

---

# Checking an SKG: does it fit the questions?

<div data-marpit-fragment>

![center](assets/skg-fit-for-questions.svg)

</div>

<div data-marpit-fragment>

&rArr; Collect the questions first, then choose nodes, edges and ontology

</div>

<div data-marpit-fragment>

&rArr; Leave out what no question needs: it still has to be maintained and checked

</div>

<!-- A graph can be complete, consistent and correct, and still not answer what we need. The questions a graph has to answer are often called competency questions. They define the scope and are also the test: write each one as a query and see if it can be answered.
Nodes and edges: anything we want to search for, count or connect should be a node; a detail we only want to read can stay a property.
Ontology: choose one that covers the domain at the level of detail of the questions, is maintained, and is used by others, so that sources can be combined. The second question needs no class hierarchy, only the types.
The choice changes the answer: in MONDO, Li-Fraumeni syndrome is not a cancer, so it is missing in the first question.
Third question: made-up example. "No" is not an error, it can also mean that the question is out of scope.
New questions come up later, so this is repeated, not done once. -->

---

<!-- _class: toc -->
<!-- header: '4 · Building SKGs' -->
<!-- _header: '' -->

# Overview

<div class="small">

1. About data and data formats
2. About knowledge graphs
3. Working with SKGs
4. **Building SKGs**
5. Enhancing AI systems with SKGs
6. Examples of SKGs in AI applications
7. Summary

</div>

---

# From tables to a graph: deciding on the mapping

<div data-marpit-fragment>

![center](assets/tables-to-graph.svg)

</div>

<div data-marpit-fragment>

&rArr; The mapping is a decision, and it comes before any tool

</div>

<div data-marpit-fragment>

&rArr; `city_id` does not say what it means: place of birth or place of residence?

</div>

<!-- The same tables as on the slide about relational data. Let the audience do the mapping first: what becomes a node, an edge, a property?
Rule of thumb: a table of things becomes a node type, each row a node, a foreign key an edge, the other columns properties. A table that only links two others (many-to-many) becomes edges, not nodes.
The table links Ada to London, but only we know that this means "born in". Naming the edge adds meaning; mapping it to a shared term such as schema:birthPlace makes it understandable for others.
Not everything has to go into the graph: only what the questions need. -->

---

# Building it by hand with networkx

<div data-marpit-fragment>

![center](assets/building-by-hand.svg)

</div>

<div data-marpit-fragment>

&rArr; Good for small graphs, prototypes and learning

</div>

<div data-marpit-fragment>

&rArr; Every new source means solving the same problems again

</div>

<!-- In section 3 we loaded lists of nodes and edges that already existed; this script creates them from the tables of the previous slide.
Meaning: "person" and "born_in" are only text here, not linked to an ontology. Provenance: we could add source, license and version, but nothing reminds us. Duplicates: networkx merges nodes with the same ID, but does not notice the same person under two IDs. Also the other way round: if a person and a city both have the ID 1, they silently become one node, so use unique IDs such as person:1. Output: the graph only exists in Python; every export is extra work. -->

---

# Which tool for which job?

<div data-marpit-fragment>

![center](assets/building-tools.svg)

</div>

<div data-marpit-fragment>

&rArr; Choose by number of sources, target format, and how often the graph is rebuilt

</div>

<!-- Only an overview, to see where BioCypher belongs.
Own script: full control, everything by hand. Database import: LOAD CSV is a Cypher command, the Data Importer has a graphical interface; both only for Neo4j. Mapping rules: RML describes the mapping in a file instead of code, Morph-KGC is one of the tools that run it. Extraction with an LLM: for text, where no tables exist; the Neo4j LLM Graph Builder is an experimental Neo4j Labs project; the model can invent or miss facts. Framework: schema and ontology in configuration files, adapters can be reused, several output formats. OntoWeaver is built on top of BioCypher and describes the mapping of tables in a file instead of adapter code.
The approaches can be combined, e.g. BioCypher can also write the graph to networkx. -->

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

# Quality and provenance when building an SKG

<div data-marpit-fragment>

![center](assets/provenance-chain.svg)

</div>

<div data-marpit-fragment>

&rArr; Provenance has to be passed on at every step, the adapter does not do it by itself

</div>

<div data-marpit-fragment>

&rArr; Strict mode checks that a source is given, not that it is right

</div>

<!-- How do we avoid the gaps from the hands-on in the first place?
Croissant describes the dataset: creator, license, version, checksums of the files. Since version 1.1 it recommends PROV-O, the W3C standard for provenance, down to single values. The table shows the idea, not the Croissant syntax.
Adapter: whoever writes it has to pass source, licence and version along with every node and edge. This also holds if an AI agent writes the adapter.
BioCypher: strict_mode is off by default. If it is on, a node or edge without source, licence or version raises an error. It only checks that the property exists: an empty value (None) passes, so the adapter should check for that.
BioCypher also reports types that are not in the schema, and duplicates.
None of the three checks if a statement is true. -->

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

- Adapter creation without installation

![height:460px](assets/agentic-workspace-screenshot.png)

---

# Hands-on: running a BioCypher adapter

- [hub.nfdi-jupyter.de/workshops/skg-course](https://hub.nfdi-jupyter.de/workshops/skg-course): `build_skg_biocypher.ipynb`

![center](assets/hands-on-biocypher.svg)

&rArr; The shared UniProt IDs connect both sources in one graph

&rArr; Strict mode finds the missing provenance: where can you look it up?

<!-- The agentic workspace writes adapters like these; here we look inside one and run it. The data is synthetic.
Look: which columns become nodes, edges, properties? The adapter label has to match the input_label in the schema.
Run: BioCypher warns about duplicate proteins, this is expected: they are in both sources and are merged by ID.
Explore: which pathways contain a protein that TP53 activates? TP53 activates MAPK1 (from the interactions), MAPK1 is in two pathways (from the pathway table).
Exercise: strict mode stops with: Property `source` missing from node P08228. Source, license and version are in the Croissant files next to the data. Use the DOI in citeAs as source; both datasets have one.
Solution: yield (*rest, {**properties, "source": source, "licence": licence, "version": version}), then wrap the nodes and edges of both adapters.
To discuss: the proteins are in both sources, but BioCypher keeps only the first version of a node, so TP53 names only the interaction dataset as source. The edges are more reliable: each one comes from one dataset. -->

---
<!-- _class: toc -->
<!-- header: '5 · Enhancing AI systems with SKGs' -->
<!-- _header: '' -->

# Overview

<div class="small">

1. About data and data formats
2. About knowledge graphs
3. Working with SKGs
4. Building SKGs
5. **Enhancing AI systems with SKGs**
6. Examples of SKGs in AI applications
7. Summary

</div>

---

# What a language model lacks

<div data-marpit-fragment>

![center](assets/ai-llm-gaps.svg)

</div>

<div data-marpit-fragment>

&rArr; A language model continues text; it does not look up facts

</div>

<!-- Your data: the model knows what was in its training texts, not our measurements or internal tables.
Sources: ask for a reference and you may get one that does not exist.
Certainty: identifiers are a good test. They look alike, and one wrong digit is a different disease. Question to the audience: how would you notice a wrong identifier?
Some chat systems can search the web; this adds sources, but the answer still has to be checked. -->

---

# Three ways to give a model knowledge

<div data-marpit-fragment>

![center](assets/ai-three-ways.svg)

</div>

<div data-marpit-fragment>

&rArr; Text search finds passages, an SKG follows connections

</div>

<div data-marpit-fragment>

&rArr; They can be combined: text for the context, the graph for the facts

</div>

<!-- RAG = retrieval-augmented generation: first search, then let the model answer with what was found. Text search usually compares meaning with embeddings.
The weak point of text search: if the first fact is in one document and the second in another, the connection between them is in neither.
Using a graph for the search is often called GraphRAG or KG-RAG. -->

---

# How a model uses an SKG

<div data-marpit-fragment>

![center](assets/skg-pipeline.svg)

</div>

<div data-marpit-fragment>

&rArr; The schema and ontology tell the model what it can ask

</div>

<div data-marpit-fragment>

&rArr; The query can be read and checked, before and after the answer

</div>

<!-- Everything from sections 3 and 4 comes together: the schema from the BioCypher configuration, Cypher from the hands-on, provenance on the statements.
The check against the ontology: "a drug encodes a disease" does not fit the schema, so the query is wrong before it runs. The model gets the error message and tries again.
What can still go wrong: a valid query that does not match the question, or a wrong summary of correct rows. So always show the query and the rows. -->

---

# Demo: an identifier without and with an SKG

<div data-marpit-fragment>

![center](assets/ai-demo-identifier.svg)

</div>

<div data-marpit-fragment>

&rArr; Same question: the SKG looks the identifier up, the model has to remember it

</div>

<!-- The graph is the one from the first hands-on (visualize_skg.ipynb).
Live, step 1: open a chat with web search switched off, and ask the question on the left. Go through the three checks with the audience; look up the identifier at https://monarchinitiative.org if needed.
Step 2: open a new chat. Paste the query result (the row on the right) together with the question, and add "Answer only from this result".
The model may well be right without the graph, this is a well-known disease. Then ask: how do you know that it is right? Ask again in a new chat, or change a digit in the identifier.
Take screenshots beforehand as a backup. -->

---

# Demo: a question about our own graph

<div data-marpit-fragment>

![center](assets/ai-demo-own-graph.svg)

</div>

<div data-marpit-fragment>

&rArr; No training text contains our data, but the graph does

</div>

<!-- The graph is the one from the BioCypher hands-on; the data is synthetic. The participants already found the answer there.
Live, step 1: ask the question in a new chat without web search. Expect real biology, for example well-known target genes of TP53. This is not wrong, but it does not describe our data.
Step 2: new chat, paste the two rows, ask again.
Be open about it: our tables are so small that they could be pasted as a whole. This no longer works with millions of statements.
The Cypher query is for the same graph in Neo4j; in the notebook we used networkx. -->

---

# Demo: a question the graph cannot answer

<div data-marpit-fragment>

![center](assets/ai-demo-gap.svg)

</div>

<div data-marpit-fragment>

&rArr; "Not in the graph" is a good answer: it shows which data is missing

</div>

<!-- Live: ask first without the graph, then in a new chat with "The query returned no rows. The graph contains proteins and pathways, no drugs. Answer only from this result."
Watch whether the model accepts the gap or fills it from memory.
A trap: the graph does contain "SOD1 inhibits TP53". SOD1 is a protein, not a drug. The types in the schema keep this apart.
Not in the graph does not mean that it does not exist: the graph only knows what we put in. -->

---

<!-- _footer: 'Ulusoy, 01/2027 · arXiv:2311.07509, arXiv:2405.11706, doi:10.1093/bioinformatics/btae560' -->

# Does it help? What studies show

<div data-marpit-fragment>

![center](assets/ai-benchmarks.svg)

</div>

<div data-marpit-fragment>

&rArr; More correct answers, and the ontology adds more on top

</div>

<div data-marpit-fragment>

&rArr; The gain is largest where the model alone is weak

</div>

<!-- Left: 43 questions on an insurance database. The same data, once as SQL, once as a knowledge graph. With the ontology check, another 8 percent are answered with "I do not know" instead of a wrong answer. Two of the authors' papers: arXiv 2311.07509 and 2405.11706. The authors work for a company that sells knowledge graph software.
Right: Soman et al. 2024, doi 10.1093/bioinformatics/btae560. The original values are 0.31 to 0.53, 0.63 to 0.79, 0.68 to 0.74.
These models are from 2023, so newer models will give other numbers. The two studies cannot be compared with each other. -->

---

<!-- _footer: 'Ulusoy, 01/2027 · arXiv:2502.11371, arXiv:2506.05690' -->

# When to use an SKG, and when not

<div data-marpit-fragment>

![center](assets/skg-when.svg)

</div>

<div data-marpit-fragment>

&rArr; For simple questions, plain text search is often as good or better

</div>

<div data-marpit-fragment>

&rArr; Test it: write down your questions and the correct answers first

</div>

<!-- Two studies compare text search with graph-based search: arXiv 2502.11371 finds that text search is better for detailed questions with one step, and graphs for questions with several steps. arXiv 2506.05690 reports that graph-based search often does worse than text search on real tasks.
Both study graphs that a language model extracted from text, not curated SKGs like ours.
Testing: 20 to 30 questions with known answers, asked without and with the graph, also some that the graph cannot answer. This connects to the slide "Checking an SKG: does it fit the questions?". -->

---

# Can I trust the answer?

<div data-marpit-fragment>

![center](assets/ai-trust.svg)

</div>

<div data-marpit-fragment>

&rArr; An SKG makes answers checkable, not automatically correct

</div>

<!-- Reasoning: over an ontology, the conclusion follows from rules, as in "Using the semantic layer in queries". The "reasoning" of a language model is generated text that can contain wrong steps.
Explanation: query, facts and sources show where the facts come from. They do not explain why the model chose this query or these words.
Uncertainty: the graph does not calculate it, but it can store it, e.g. a confidence value or the type of evidence on each edge. In the hands-on data this is the column evidence_code. If the language model says "I am 90 percent sure", this is a different matter and needs its own test.
Responsibility: a graph passes on the bias of its sources, e.g. well-studied genes have more edges. Personal data needs a legal basis. Someone has to be responsible for the result.
Only an overview: uncertainty quantification and responsible AI would each fill their own course. -->

---



<!-- _class: toc -->
<!-- header: '6 · Examples of SKGs in AI applications' -->
<!-- _header: '' -->

# Overview

<div class="small">

1. About data and data formats
2. About knowledge graphs
3. Working with SKGs
4. Building SKGs
5. Enhancing AI systems with SKGs
6. **Examples of SKGs in AI applications**
7. Summary

</div>

---

# What does the AI do with the graph?

<div data-marpit-fragment>

![center](assets/ai-roles.svg)

</div>

<div data-marpit-fragment>

&rArr; The roles can be combined: one AI builds, another one asks

</div>

<!-- The examples in this section follow these roles. AI builds: social media, digital humanities, astronomy. AI queries: chemistry, materials science, biomedicine.
The graph checks: this is the ontology check from section 5, and the strict mode of BioCypher from section 4. -->

---

<!-- _footer: 'Ulusoy, 01/2027 · Graph created by Yasamin Fazeli' -->

# Social media: a graph from posts and hashtags

<div data-marpit-fragment>

![center](assets/example-social-media.svg)

</div>

<div data-marpit-fragment>

&rArr; It connects posts, but the types have no specific meaning yet

</div>

<div data-marpit-fragment>

&rArr; Real posts: may we store names, countries and emotions? Who decides?

</div>

<!-- Created by Yasamin Fazeli in the agentic workspace. Dataset: Social Media Sentiments Analysis Dataset, Kashish Parmar, Kaggle, CC0.
The drawing shows three posts from the graph. "Positive" is the only thing that connects them: they share no user and no hashtag, and "fitness" and "fitnessgoals" are not linked.
Meaning: the four types are only "named things" in Biolink, a biomedical ontology. Next step: ontologies that fit, e.g. SIOC for users and posts (http://rdfs.org/sioc/spec/) and Onyx for emotions (http://www.gsi.upm.es/ontologies/onyx/).
Question to the audience, responsible AI: would you be allowed to do this with real posts? Points to collect: names together with country and emotion are personal data; the person did not agree to being labeled; the label can be wrong, for example with irony; "positive" depends on language and culture; users are identified by name only, so two people with the same name become one.
This leads back to the slide "Can I trust the answer?". -->

---

<!-- _footer: 'Ulusoy, 01/2027 · arXiv:2511.10354' -->

# Digital humanities: genuine or forged?

<div data-marpit-fragment>

![center](assets/example-humanities.svg)

</div>

<div data-marpit-fragment>

&rArr; The graph keeps contradicting claims, each with its author and evidence

</div>

<div data-marpit-fragment>

&rArr; Titles and dates are extracted reliably, the claims themselves less so

</div>

<!-- Schimmenti et al. 2025, University of Bologna and KNAW Humanities Cluster, Amsterdam.
The Donation of Constantine: a decree in which Emperor Constantine supposedly gave the Pope authority over Rome. In the 15th century, Lorenzo Valla showed that its Latin fits the 8th century, not the 4th. Wikidata only says "historical forgery"; the debate is lost.
The graph uses an ontology for scholarly interpretations (SEBI), which reuses PROV-O, known from section 4. The drawing is simplified and does not use the original terms.
Uncertainty: the values in brackets are from the example output in the paper. The model reads from the text how confident the scholar is: "forgery" high, "8th century" medium. This records the uncertainty of the scholar, not of the language model.
The authors collected 581 articles and report the test on 45 of them. Results (F1 score, 1 is perfect): metadata such as title and date 0.97 to 0.99, people and other entities 0.71 to 0.80, claims 0.66 to 0.75. The best model depends on the task. The authors say that a human still has to check the result.
To discuss: in which fields do sources contradict each other, and what would you keep in the graph? -->

---

<!-- _footer: 'Ulusoy, 01/2027 · arXiv:2406.01391' -->

# Astronomy: concepts from 300,000 papers

<div data-marpit-fragment>

![center](assets/example-astronomy.svg)

</div>

<div data-marpit-fragment>

&rArr; The graph shows how methods such as machine learning enter a field

</div>

<div data-marpit-fragment>

&rArr; The model also invented some concepts, so the result was cleaned

</div>

<!-- Sun et al. 2024. The language model extracts concepts from each paper and similar concepts are merged. Two concepts are linked if the papers about them cite each other.
Result: new methods are first adopted, and only later lead to new discoveries. For machine learning, the authors see few new concepts so far.
This is a knowledge graph of concepts, without a formal ontology. Question to the audience: what would an ontology add here? -->

---

<!-- _footer: 'Ulusoy, 01/2027 · doi:10.1017/dce.2025.12' -->

# Chemistry: asking The World Avatar

<div data-marpit-fragment>

![center](assets/example-chemistry.svg)

</div>

<div data-marpit-fragment>

&rArr; The model translates the question, the knowledge graph gives the answer

</div>

<!-- Marie is the question-answering system of The World Avatar, University of Cambridge. Here it is used for metal-organic polyhedra: cage-like molecules, for example for separation, drug delivery and catalysis.
The question is from the paper. Note the expert terms: the system first has to find out which entities in the graph are meant.
It uses RDF and SPARQL, not Cypher: the same principle with the other data model.
If a question is misunderstood or the data is missing, no data is found and the user is told so.
Source: Data-Centric Engineering 6, e22 (2025). -->

---

<!-- _footer: 'Ulusoy, 01/2027 · arXiv:2309.11361' -->

# Materials science: from question to query

<div data-marpit-fragment>

![center](assets/example-materials.svg)

</div>

<div data-marpit-fragment>

&rArr; A matching example query helps the model more than the ontology alone

</div>

<!-- Metal-organic frameworks (MOFs) are porous materials, for example for gas storage. The graph combines the Cambridge Structural Database with synthesis steps from publications.
F1 score: 1 means that all queries are correct. Tested with ChatGPT in 2023: 0.411, 0.829 and 0.891.
In practice: collect good queries together with their questions, they are valuable for the AI system. -->

---

<!-- _footer: 'Ulusoy, 01/2027 · doi:10.1093/bioinformatics/btae560, arXiv:2305.06488' -->

# Biomedicine: KG-RAG and BioChatter

<div data-marpit-fragment>

![center](assets/example-biomedicine.svg)

</div>

<div data-marpit-fragment>

&rArr; The schema you write for BioCypher also helps the AI to ask

</div>

<!-- KG-RAG: University of California San Francisco. The accuracy is on the slide "Does it help?".
BioChatter: from the BioCypher community. The score compares two ways of using the same graph: giving the model the whole schema at once (0.444), or guiding it step by step to the relevant parts (0.818). So this is not a comparison without and with a graph.
CROssBAR-LLM from section 2 is a further example. -->

---

# Large SKGs in different fields

<div data-marpit-fragment>

![center](assets/ai-large-skgs.svg)

</div>

<div data-marpit-fragment>

&rArr; OmniPath, IGVF and IggyTop have BioCypher adapters

</div>

<div data-marpit-fragment>

&rArr; KnowWhereGraph uses RDF and has a public query interface

</div>

<!-- OmniPath: molecular biology prior knowledge, developed in the Saez Lab and Korcsmaros Lab. Adapter: https://github.com/biocypher/omnipath-secondary-adapter
IGVF: Impact of Genomic Variation on Function, nearly 3 billion nodes and over 7.5 billion edges. https://catalog.igvf.org/, https://github.com/IGVF-DACC/igvf-catalog
IggyTop: immune receptor-epitope interactions. https://github.com/biocypher/iggytop
KnowWhereGraph: about 30 datasets on environment, disasters and population, used for example in disaster relief. arXiv 2502.13874 -->

---

# Do you need an SKG?

<div data-marpit-fragment>

![center](assets/skg-decision.svg)

</div>

<div data-marpit-fragment>

&rArr; Start small: one question, two sources, one shared identifier

</div>

<!-- Let the participants answer the four questions for their own project, in pairs, for about two minutes.
A graph can also be useful without AI: the questions are the same. -->

---

<!-- header: '' -->

# Summary: what you can do now

<div data-marpit-fragment>

![center](assets/summary-goals.svg)

</div>

<div data-marpit-fragment>

&rArr; Which goals can you check off, and where do you still have questions?

</div>

<!-- These are the learning goals from the course page. Go through them and let the participants name an example for each before you do.
1. Understand concepts of knowledge graphs, SKGs, linked data, ontologies, and their relations. Sections 1 and 2: relational and linked data, then from a plain graph to a knowledge graph, the semantic layer and the ontology.
2. Identify and model entities and relationships, as well as semantic concepts. Section 2: typed things, named relationships. Section 3: the example graph with genes, proteins and diseases, and "does it fit the questions?".
3. Use ontologies and controlled vocabularies to provide shared, machine-interpretable meaning to data. Section 2: Gene Ontology and schema.org. Section 3: is_a finds BRCA1 and TP53 as cancer genes, although nobody entered it; shared identifiers connect sources.
4. Transform relational data into a knowledge graph, and develop or use data adapters to extract, transform, and map relational data according to an ontology. Section 4: the foreign key becomes an edge, networkx by hand, two BioCypher adapters in the hands-on, missing provenance found with strict mode. AI agents can help to write the adapter.
5. Assess the benefits and limitations for integrating and reusing research data and different use cases. Section 5: without and with an SKG, what studies show, "Can I trust the answer?". Section 6: examples from different fields, and "Do you need an SKG?".
To be honest about the limits: we ran adapters and looked inside them, but did not write one from scratch. -->

---

