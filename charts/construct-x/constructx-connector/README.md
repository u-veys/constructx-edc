# constructx-connector

A Helm chart for Construct-X Eclipse Data Space Connector. The connector deployment consists of three runtime consists of a
Control Plane, a Data Plane and an Identity Hub.

This is a Chart for the [Construct-X Local Docker Testbed](https://github.com/project-construct-x/constructx-edc/tree/develop/edc-controlplane/edc-controlplane-construct-x/local).

### Preconditions

- You'll need to load the images for the Control Plane, Data Plane and Identity Hub into your Cluster. To build the images, please follow the instructions in the [Construct-X Local Docker Testbed](https://github.com/project-construct-x/constructx-edc/blob/23d4813dced70acdcb12ad19ff328e05cb36a42b/edc-controlplane/edc-controlplane-construct-x/local/README.md?plain=1#L18).
- An Issuerservice must be available to issue Verifiable Credentials for the Identity Hub. 

### Configure the chart

Be sure to provide the following configuration entries to your Construct-X EDC Helm chart:
- `identityhub.sts.oauth.client.id`: the client ID of your participant
- `identityhub.sts.oauth.client.secret_alias`: alias under which you **will** save (additionalProperties.clientSecret in the Participant Registration) or already saved your Participant client secret in the vault
- `identityhub.id`: id of the participant

### Launching the application

As an easy starting point, please consider using [this example configuration](./example-values.yaml)
to launch the application.
Combined, run this shell command to start the Construct-X EDC runtime:

```shell
helm package .
helm dependency build
 
helm install my-release <path-to-the-chart-package> \
     -f example-values.yaml
```
