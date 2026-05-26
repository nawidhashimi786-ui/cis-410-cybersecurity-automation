# Week 8 Comparison: On-Premise Docker vs Cloud Run

In Weeks 3–5, I deployed the Flask application to virtual machines using Docker and SSH. That method worked, but it required more manual steps. I had to connect to the VM, build or pull the container, restart services, and make sure the correct ports were open. If something failed, I had to troubleshoot the VM directly.

In Week 8, I deployed the Flask application using Artifact Registry and Cloud Run. With this method, the Docker image is built once, pushed to Artifact Registry, and then deployed to Cloud Run. Cloud Run is easier because Google manages the server, scaling, HTTPS URL, and service availability.

The CI/CD pipeline also improves security and automation. GitHub Actions uses OIDC to authenticate to Google Cloud without storing a long service account key. The workflow builds the image, pushes it to Artifact Registry, and deploys it to Cloud Run automatically.

Overall, Cloud Run is simpler for this type of Flask application because it reduces infrastructure management. The VM method is useful for learning Docker and server administration, but Cloud Run is better for automated cloud deployment because it is serverless, scalable, and easier to maintain.
