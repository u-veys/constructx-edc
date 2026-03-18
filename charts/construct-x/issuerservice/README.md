# constructx-issuerservice

### Preconditions
 
- You'll need to load the image for the Issuerservice into your Cluster. To build the image, please follow the instructions in the [Construct-X Local Docker Testbed](https://github.com/project-construct-x/constructx-edc/blob/23d4813dced70acdcb12ad19ff328e05cb36a42b/edc-controlplane/edc-controlplane-construct-x/local/README.md?plain=1#L18).

### Configure the chart

Be sure to provide the following configuration entry to your Construct-X Issuerservice Helm chart:
- `issuerservice.id`: the id of the issuerservice

### Launching the application

```shell
helm dependency build
helm package .
 
helm install my-release <path-to-the-chart-package> \
     -f example-values.yaml
```