# Terraform creates version 1 from the stub. curbside-backend's deploy workflow
# publishes every later version under this exact name and moves functions onto it.
resource "aws_lambda_layer_version" "shared" {
  layer_name          = "${var.app_name}-shared-packages"
  filename            = "templates/lambda_stub.zip"
  compatible_runtimes = [var.lambda_runtime]

  lifecycle {
    ignore_changes = [filename, source_code_hash]
  }
}
