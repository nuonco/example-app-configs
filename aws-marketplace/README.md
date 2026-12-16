<center>

<h1>AWS Marketplace App Config</h1>

{{ if .nuon.install_stack.outputs }} AWS | {{ dig "account_id" "000000000000" .nuon.install_stack.outputs }} |
{{ dig "region" "xx-vvvv-0" .nuon.install_stack.outputs }} {{ else }} AWS | 000000000000 | xx-vvvv-0 {{ end }}

</center>

A Lambda function behind API Gateway on a Nuon-managed domain, sold through an AWS Marketplace SaaS listing with
Quick Launch. Buyers subscribe in AWS Marketplace, register through the control plane's fulfillment page, and
launch the install stack from Quick Launch in their own account.

## What makes it Marketplace-ready

- The provision, maintenance and deprovision roles use one scoped policy, `permissions/workload_policy.json`.
  AWS Marketplace rejects templates with `AdministratorAccess` or broad IAM grants.
- Every role a component creates inherits the install's permissions boundary. The install stack outputs the boundary
  as `workload_boundary_arn`, the component takes it as a variable, and the Lambda module applies it to the
  function's role.
- There is no break glass role and no managed policy.

## Setup

Fill in `aws_marketplace.toml` with your SaaS product, container product, seller cloud connection and package bucket.
Then follow the [AWS Marketplace guide](https://docs.nuon.co/guides/aws-marketplace) to sync the config and publish
the listing.

The install stack uses the published `runner/asg-marketplace` template, which boots the runner from an image in your
container product instead of downloading a script. Create a `runner` repository under `repository_prefix` and copy
the runner into it before you stage the template:

```bash
nuon marketplace release --version 1.0.0 --runner --aws-profile seller
```

## Components

- `lambda_function`: a Python Lambda function.
- `certificate`: an ACM certificate for the install's public domain.
- `api_gateway`: an HTTP API with a custom domain that routes to the function.

{{ if .nuon.components.api_gateway.outputs }}
The API is live at `https://{{ .nuon.inputs.inputs.sub_domain }}.{{ .nuon.install.sandbox.outputs.nuon_dns.public_domain.name }}`.
{{ end }}
