# BioCypher example for the hands-on

Two adapters that build one knowledge graph, used by [`build_skg_biocypher.ipynb`](../build_skg_biocypher.ipynb).

- `data/`: two synthetic datasets (protein interactions, proteins in pathways), each with its Croissant metadata
- `config/`: BioCypher settings, the schema, and a copy of the ontology
- `adapters/`: one adapter per dataset

Based on [python-ui-adapter-extended](https://github.com/iulusoy/python-ui-adapter-extended) (MIT, see `LICENSE`).
Changed for the course: the graph is built in memory instead of for a Neo4j import, and the paths are adapted.

`config/biolink-model-v3.2.1.ttl` is an unchanged copy from the [Biolink Model](https://github.com/biolink/biolink-model/tree/v3.2.1), Apache License 2.0.
