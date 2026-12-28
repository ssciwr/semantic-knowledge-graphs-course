# How to visualize the knowledge graphs

In the course we visualize semantic knowledge graphs directly in Jupyter with
[yFiles Graphs for Jupyter](https://github.com/yWorks/yfiles-jupyter-graphs).
It is a pip-installable Jupyter widget, so **no Java and no Neo4j Desktop** are needed.

There are two ways to use it:

| | Option A: local, networkx | Option B: Neo4j + Cypher |
|---|---|---|
| Package | `yfiles-jupyter-graphs` | `yfiles-jupyter-graphs-for-neo4j` |
| Graph lives in | a Python `networkx` graph in the notebook | a Neo4j database (e.g. Neo4j AuraDB Free in the cloud) |
| Query language | Python | Cypher (`MATCH ...`) |
| Accounts needed | none | Neo4j Aura account (free) |
| Works offline | mostly (see notes below) | no |

The sample notebook [`notebooks/visualize_skg.ipynb`](../notebooks/visualize_skg.ipynb) shows both options.
It loads its example graph from `nodes.csv` and `edges.csv` in [`notebooks/data/`](../notebooks/data/), so keep that folder next to the notebook.

## Prerequisites

- Python >= 3.9 with Jupyter (JupyterLab, Jupyter Notebook, or VS Code with the Jupyter extension).
  Google Colab also works if you cannot install anything locally.
- `ipywidgets` >= 7.6 (installed automatically as a dependency).

## Option A: visualize a networkx graph locally

Install (`jupyterlab` can be left out if you already have Jupyter; the rest is about 16 MB):

```bash
pip install jupyterlab yfiles-jupyter-graphs networkx
```

Minimal example:

```python
import networkx as nx
from yfiles_jupyter_graphs import GraphWidget

G = nx.DiGraph()
G.add_node("TP53", label="Gene")
G.add_node("p53", label="Protein")
G.add_edge("TP53", "p53", label="encodes")

w = GraphWidget(graph=G)
w
```

The widget shows the graph interactively. In the toolbar and side panels you can

- switch between automatic layouts (organic, hierarchic, circular, ...),
- search for nodes,
- inspect node and edge properties,
- explore the neighborhood of a selected node.

BioCypher can write its output to a networkx graph, so a BioCypher-built knowledge graph can be shown the same way without a database.

## Option B: run Cypher on Neo4j and visualize the result

Use this if you want to write Cypher queries (e.g. `MATCH`) and see the resulting subgraph.

1. Create a free database at [Neo4j AuraDB](https://neo4j.com/cloud/aura-free/) (browser only, no installation).
   Save the connection URI, user name and password that are shown once after creating the instance.
2. Install:

   ```bash
   pip install jupyterlab yfiles-jupyter-graphs-for-neo4j neo4j
   ```

3. Set the credentials as environment variables before starting Jupyter, so they do not end up in the notebook:

   ```bash
   export NEO4J_URI="neo4j+s://<your-instance>.databases.neo4j.io"
   export NEO4J_USERNAME="neo4j"
   export NEO4J_PASSWORD="<your-password>"
   ```

4. In the notebook:

   ```python
   import os
   from neo4j import GraphDatabase
   from yfiles_jupyter_graphs_for_neo4j import Neo4jGraphWidget

   driver = GraphDatabase.driver(
       os.environ["NEO4J_URI"],
       auth=(os.environ["NEO4J_USERNAME"], os.environ["NEO4J_PASSWORD"]),
   )
   g = Neo4jGraphWidget(driver)
   g.show_cypher("MATCH (s)-[r]->(t) RETURN s, r, t LIMIT 25")
   ```

Notes for Aura Free:

- Free instances have size limits and are paused after a period of inactivity; resume them in the Aura console.
- `neo4j-admin import` (used by BioCypher's Neo4j output) is not available on Aura. Load data with `LOAD CSV` from a public URL or with the Python driver, as in the sample notebook.

If you already have a local Neo4j (Desktop or Docker), use its URI (e.g. `neo4j://localhost:7687`) instead.

## Notes

- **License:** `yfiles-jupyter-graphs` is free to use inside Jupyter on a per-user basis
  ([license](https://github.com/yWorks/yfiles-jupyter-graphs/blob/main/LICENSE.md)).
  It may not be used outside of Jupyter or in automated pipelines.
  `yfiles-jupyter-graphs-for-neo4j` is MIT licensed.
- **Data sharing:** according to its license, the widget may send anonymized usage statistics and anonymized graph data to yWorks.
  Keep this in mind before visualizing sensitive research data.
- **Offline use:** not documented; map backgrounds certainly require internet access.
