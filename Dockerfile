# Single-user image for running the course notebooks on a JupyterHub.
# Based on the Jupyter Docker Stacks, which already contain JupyterLab and
# `jupyterhub-singleuser`, run as the unprivileged user `jovyan`.
#
# Build:  docker build -t skg-course .
# Test locally (without a hub):  docker run --rm -p 8888:8888 skg-course
FROM quay.io/jupyter/minimal-notebook:python-3.12

# Python dependencies for the notebooks
COPY --chown=${NB_UID}:${NB_GID} requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt && \
    rm /tmp/requirements.txt && \
    fix-permissions "${CONDA_DIR}" && \
    fix-permissions "/home/${NB_USER}"

# Course material. Copied to /opt/course, because a JupyterHub usually mounts
# a persistent volume over /home/jovyan, which would hide files baked into
# the home directory. The start hook below copies it into the home directory
# on first start (existing copies of the user are never overwritten).
COPY --chown=${NB_UID}:${NB_GID} notebooks /opt/course/notebooks
COPY --chown=${NB_UID}:${NB_GID} instructions /opt/course/instructions
COPY --chown=${NB_UID}:${NB_GID} README.md /opt/course/README.md

USER root
RUN printf '%s\n' \
      '#!/bin/bash' \
      'if [ ! -e "/home/${NB_USER}/skg-course" ]; then' \
      '    cp -r /opt/course "/home/${NB_USER}/skg-course"' \
      '    chown -R "${NB_UID}:${NB_GID}" "/home/${NB_USER}/skg-course" 2>/dev/null || true' \
      'fi' \
      > /usr/local/bin/before-notebook.d/10-copy-course.sh && \
    chmod +x /usr/local/bin/before-notebook.d/10-copy-course.sh
USER ${NB_UID}

WORKDIR /home/${NB_USER}
