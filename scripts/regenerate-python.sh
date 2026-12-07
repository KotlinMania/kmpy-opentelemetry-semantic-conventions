#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
cli=${PYTHON_KOTLIN_ANTLR:-"$root/../python-kotlin-antlr/build/local-python-proof/python-kotlin-antlr.kexe"}
source_root="$root/tmp/opentelemetry_semantic_conventions-0.67b1/src/opentelemetry/semconv"
output_root="$root/src/common/commonMain/kotlin"
provenance_prefix="upstream-python: opentelemetry-semantic-conventions v0.67b1 opentelemetry_semantic_conventions-0.67b1/src/opentelemetry/semconv/"
modules=(
    __init__.py
    _incubating/attributes/app_attributes.py
    _incubating/attributes/artifact_attributes.py
    _incubating/attributes/aws_attributes.py
    _incubating/attributes/az_attributes.py
    _incubating/attributes/azure_attributes.py
    _incubating/attributes/browser_attributes.py
    _incubating/attributes/cassandra_attributes.py
    _incubating/attributes/cicd_attributes.py
    _incubating/attributes/client_attributes.py
    _incubating/attributes/cloud_attributes.py
    _incubating/attributes/cloudevents_attributes.py
    _incubating/attributes/cloudfoundry_attributes.py
    _incubating/attributes/code_attributes.py
    _incubating/attributes/container_attributes.py
    _incubating/attributes/cpu_attributes.py
    _incubating/attributes/cpython_attributes.py
    _incubating/attributes/db_attributes.py
    _incubating/attributes/deployment_attributes.py
    _incubating/attributes/destination_attributes.py
    _incubating/attributes/device_attributes.py
    _incubating/attributes/disk_attributes.py
    _incubating/attributes/dns_attributes.py
    _incubating/attributes/elasticsearch_attributes.py
    _incubating/attributes/enduser_attributes.py
    _incubating/attributes/error_attributes.py
    _incubating/attributes/event_attributes.py
    _incubating/attributes/exception_attributes.py
    _incubating/attributes/faas_attributes.py
    _incubating/attributes/feature_flag_attributes.py
    _incubating/attributes/file_attributes.py
    _incubating/attributes/gcp_attributes.py
    _incubating/attributes/gen_ai_attributes.py
    _incubating/attributes/geo_attributes.py
    _incubating/attributes/graphql_attributes.py
    _incubating/attributes/heroku_attributes.py
    _incubating/attributes/host_attributes.py
    _incubating/attributes/http_attributes.py
    _incubating/attributes/hw_attributes.py
    _incubating/attributes/jsonrpc_attributes.py
    _incubating/attributes/k8s_attributes.py
    _incubating/attributes/kafka_attributes.py
    _incubating/attributes/linux_attributes.py
    _incubating/attributes/log_attributes.py
    _incubating/attributes/mainframe_attributes.py
    _incubating/attributes/mcp_attributes.py
    _incubating/attributes/message_attributes.py
    _incubating/attributes/messaging_attributes.py
    _incubating/attributes/net_attributes.py
    _incubating/attributes/network_attributes.py
    _incubating/attributes/nfs_attributes.py
    _incubating/attributes/oci_attributes.py
    _incubating/attributes/onc_rpc_attributes.py
    _incubating/attributes/openai_attributes.py
    _incubating/attributes/openshift_attributes.py
    _incubating/attributes/opentracing_attributes.py
    _incubating/attributes/oracle_attributes.py
    _incubating/attributes/oracle_cloud_attributes.py
    _incubating/attributes/os_attributes.py
    _incubating/attributes/otel_attributes.py
    _incubating/attributes/other_attributes.py
    _incubating/attributes/peer_attributes.py
    _incubating/attributes/pool_attributes.py
    _incubating/attributes/pprof_attributes.py
    _incubating/attributes/process_attributes.py
    _incubating/attributes/profile_attributes.py
    _incubating/attributes/rabbitmq_attributes.py
    _incubating/attributes/rocketmq_attributes.py
    _incubating/attributes/rpc_attributes.py
    _incubating/attributes/security_rule_attributes.py
    _incubating/attributes/server_attributes.py
    _incubating/attributes/service_attributes.py
    _incubating/attributes/session_attributes.py
    _incubating/attributes/source_attributes.py
    _incubating/attributes/system_attributes.py
    _incubating/attributes/telemetry_attributes.py
    _incubating/attributes/test_attributes.py
    _incubating/attributes/thread_attributes.py
    _incubating/attributes/tls_attributes.py
    _incubating/attributes/url_attributes.py
    _incubating/attributes/user_agent_attributes.py
    _incubating/attributes/user_attributes.py
    _incubating/attributes/vcs_attributes.py
    _incubating/attributes/webengine_attributes.py
    _incubating/attributes/zos_attributes.py
    _incubating/metrics/azure_metrics.py
    _incubating/metrics/cicd_metrics.py
    _incubating/metrics/container_metrics.py
    _incubating/metrics/cpu_metrics.py
    _incubating/metrics/cpython_metrics.py
    _incubating/metrics/db_metrics.py
    _incubating/metrics/dns_metrics.py
    _incubating/metrics/faas_metrics.py
    _incubating/metrics/gen_ai_metrics.py
    _incubating/metrics/http_metrics.py
    _incubating/metrics/hw_metrics.py
    _incubating/metrics/k8s_metrics.py
    _incubating/metrics/mcp_metrics.py
    _incubating/metrics/messaging_metrics.py
    _incubating/metrics/nfs_metrics.py
    _incubating/metrics/openshift_metrics.py
    _incubating/metrics/otel_metrics.py
    _incubating/metrics/process_metrics.py
    _incubating/metrics/rpc_metrics.py
    _incubating/metrics/system_metrics.py
    _incubating/metrics/vcs_metrics.py
    attributes/__init__.py
    attributes/client_attributes.py
    attributes/code_attributes.py
    attributes/container_attributes.py
    attributes/db_attributes.py
    attributes/deployment_attributes.py
    attributes/error_attributes.py
    attributes/exception_attributes.py
    attributes/http_attributes.py
    attributes/k8s_attributes.py
    attributes/network_attributes.py
    attributes/otel_attributes.py
    attributes/rpc_attributes.py
    attributes/server_attributes.py
    attributes/service_attributes.py
    attributes/telemetry_attributes.py
    attributes/url_attributes.py
    attributes/user_agent_attributes.py
    metrics/__init__.py
    metrics/db_metrics.py
    metrics/http_metrics.py
    metrics/rpc_metrics.py
    resource/__init__.py
    schemas.py
    trace/__init__.py
    version/__init__.py
)
module=
check=false
while (($#)); do
    case $1 in
        --check) check=true; shift ;;
        --module)
            if [[ -z ${2:-} ]]; then
                echo 'Usage: regenerate-python.sh [--check] [--module <Python module>]' >&2
                exit 2
            fi
            found=false
            for m in "${modules[@]}"; do
                if [[ $m == "$2" ]]; then found=true; break; fi
            done
            $found || { echo "Unknown opentelemetry-semantic-conventions module: $2" >&2; exit 2; }
            module=$2; shift 2 ;;
        *) echo 'Usage: regenerate-python.sh [--check] [--module <Python module>]' >&2; exit 2 ;;
    esac
done
mkdir -p "$root/build"
scratch=$(mktemp -d "$root/build/regenerate-python.XXXXXXXX")
trap 'rm -rf -- "$scratch"' EXIT
"$cli" plan-modules io.github.kotlinmania.opentelemetrysemconv "${modules[@]}" > "$scratch/layout"
selected_outputs=()
while IFS=$'\t' read -r input package output kind; do
    [[ "$kind" == source ]] || { echo "Stub emission is not supported: $input" >&2; exit 2; }
    mkdir -p "$scratch/${output%/*}"
    if [[ -z $module || $module == "$input" ]]; then
        selected_outputs+=("$input"$'\t'"$output")
    fi
done < "$scratch/layout"
(("${#selected_outputs[@]}" > 0))
"$cli" translate-batch \
    --package-prefix io.github.kotlinmania.opentelemetrysemconv \
    --source-root "$source_root" \
    --external-root "opentelemetry:io.github.kotlinmania.opentelemetryapi=$root/../kmpy-opentelemetry-api/tmp/opentelemetry_api-1.46.1/src/opentelemetry" \
    --external-root "typing_extensions:io.github.kotlinmania.typingextensions=$root/../kmpy-typing-extensions/tmp/typing_extensions-4.16.0/src" \
    --output-root "$scratch" \
    --provenance-prefix "$provenance_prefix" \
    "${modules[@]}"
for entry in "${selected_outputs[@]}"; do
    input=${entry%%$'\t'*}
    output=${entry#*$'\t'}
    dest="$output_root/$output"
    provenance="// $provenance_prefix$input"
    if [[ -e $dest || -L $dest ]]; then
        if [[ ! -f $dest || -L $dest ]] || [[ $(head -n 1 -- "$dest") != "$provenance" ]]; then
            echo "Refusing to replace a file without matching provenance: $dest" >&2
            exit 2
        fi
    fi
    if $check; then
        cmp "$scratch/$output" "$dest"
    else
        mkdir -p "$output_root/${output%/*}"
        mv -f -- "$scratch/$output" "$dest"
    fi
done
