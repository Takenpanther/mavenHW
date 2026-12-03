# mavenHW

This is a Java web app made with Apache Maven, contained with Docker,
deployed to Kubernetes, and automated with a Jenkins CI/CD pipeline.

# Prerequisites:
- Java Development Kit (JDK): Version 21 or higher
- Apache Maven: Version 3.9.16 or higher
- Docker Desktop: Version 29.10.1
- Kubernetes: Version 1.36.1

# Build Commands
- run mvn -f HW12/pom.xml clean verify
- 
# Main Files
- pom.xml: The Maven Project file that defines the project metadata, dependencies, and packaging format.
- src/: The source code of the project.
- Dockerfile: The file that defines the instructions for building the docker container image.
- k8s/ folder: Contains the YAML manifests used to run and expose the container in kubernetes.
- Jenkinsfile: Contains the pipeline used to automate building, pushing, and deploying updates.
