public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum SecurityClusterPrivilege: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.SecurityClusterPrivilege.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityClusterPrivilege.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "cancel_task": .cancelTask
            case "clone_api_key": .cloneApiKey
            case "create_snapshot": .createSnapshot
            case "cross_cluster_replication": .crossClusterReplication
            case "cross_cluster_search": .crossClusterSearch
            case "delegate_pki": .delegatePki
            case "grant_api_key": .grantApiKey
            case "manage": .manage
            case "manage_api_key": .manageApiKey
            case "manage_autoscaling": .manageAutoscaling
            case "manage_behavioral_analytics": .manageBehavioralAnalytics
            case "manage_ccr": .manageCcr
            case "manage_data_frame_transforms": .manageDataFrameTransforms
            case "manage_data_stream_global_retention": .manageDataStreamGlobalRetention
            case "manage_enrich": .manageEnrich
            case "manage_esql": .manageEsql
            case "manage_ilm": .manageIlm
            case "manage_index_templates": .manageIndexTemplates
            case "manage_inference": .manageInference
            case "manage_ingest_pipelines": .manageIngestPipelines
            case "manage_logstash_pipelines": .manageLogstashPipelines
            case "manage_ml": .manageMl
            case "manage_oidc": .manageOidc
            case "manage_own_api_key": .manageOwnApiKey
            case "manage_pipeline": .managePipeline
            case "manage_reindex": .manageReindex
            case "manage_rollup": .manageRollup
            case "manage_saml": .manageSaml
            case "manage_search_application": .manageSearchApplication
            case "manage_search_query_rules": .manageSearchQueryRules
            case "manage_search_synonyms": .manageSearchSynonyms
            case "manage_security": .manageSecurity
            case "manage_service_account": .manageServiceAccount
            case "manage_slm": .manageSlm
            case "manage_token": .manageToken
            case "manage_transform": .manageTransform
            case "manage_user_profile": .manageUserProfile
            case "manage_watcher": .manageWatcher
            case "monitor": .monitor
            case "monitor_data_frame_transforms": .monitorDataFrameTransforms
            case "monitor_data_stream_global_retention": .monitorDataStreamGlobalRetention
            case "monitor_enrich": .monitorEnrich
            case "monitor_esql": .monitorEsql
            case "monitor_inference": .monitorInference
            case "monitor_ml": .monitorMl
            case "monitor_reindex": .monitorReindex
            case "monitor_rollup": .monitorRollup
            case "monitor_snapshot": .monitorSnapshot
            case "monitor_stats": .monitorStats
            case "monitor_text_structure": .monitorTextStructure
            case "monitor_transform": .monitorTransform
            case "monitor_watcher": .monitorWatcher
            case "none": .none
            case "post_behavioral_analytics_event": .postBehavioralAnalyticsEvent
            case "read_ccr": .readCcr
            case "read_fleet_secrets": .readFleetSecrets
            case "read_ilm": .readIlm
            case "read_pipeline": .readPipeline
            case "read_security": .readSecurity
            case "read_slm": .readSlm
            case "transport_client": .transportClient
            case "write_connector_secrets": .writeConnectorSecrets
            case "write_fleet_secrets": .writeFleetSecrets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .cancelTask: "cancel_task"
        case .cloneApiKey: "clone_api_key"
        case .createSnapshot: "create_snapshot"
        case .crossClusterReplication: "cross_cluster_replication"
        case .crossClusterSearch: "cross_cluster_search"
        case .delegatePki: "delegate_pki"
        case .grantApiKey: "grant_api_key"
        case .manage: "manage"
        case .manageApiKey: "manage_api_key"
        case .manageAutoscaling: "manage_autoscaling"
        case .manageBehavioralAnalytics: "manage_behavioral_analytics"
        case .manageCcr: "manage_ccr"
        case .manageDataFrameTransforms: "manage_data_frame_transforms"
        case .manageDataStreamGlobalRetention: "manage_data_stream_global_retention"
        case .manageEnrich: "manage_enrich"
        case .manageEsql: "manage_esql"
        case .manageIlm: "manage_ilm"
        case .manageIndexTemplates: "manage_index_templates"
        case .manageInference: "manage_inference"
        case .manageIngestPipelines: "manage_ingest_pipelines"
        case .manageLogstashPipelines: "manage_logstash_pipelines"
        case .manageMl: "manage_ml"
        case .manageOidc: "manage_oidc"
        case .manageOwnApiKey: "manage_own_api_key"
        case .managePipeline: "manage_pipeline"
        case .manageReindex: "manage_reindex"
        case .manageRollup: "manage_rollup"
        case .manageSaml: "manage_saml"
        case .manageSearchApplication: "manage_search_application"
        case .manageSearchQueryRules: "manage_search_query_rules"
        case .manageSearchSynonyms: "manage_search_synonyms"
        case .manageSecurity: "manage_security"
        case .manageServiceAccount: "manage_service_account"
        case .manageSlm: "manage_slm"
        case .manageToken: "manage_token"
        case .manageTransform: "manage_transform"
        case .manageUserProfile: "manage_user_profile"
        case .manageWatcher: "manage_watcher"
        case .monitor: "monitor"
        case .monitorDataFrameTransforms: "monitor_data_frame_transforms"
        case .monitorDataStreamGlobalRetention: "monitor_data_stream_global_retention"
        case .monitorEnrich: "monitor_enrich"
        case .monitorEsql: "monitor_esql"
        case .monitorInference: "monitor_inference"
        case .monitorMl: "monitor_ml"
        case .monitorReindex: "monitor_reindex"
        case .monitorRollup: "monitor_rollup"
        case .monitorSnapshot: "monitor_snapshot"
        case .monitorStats: "monitor_stats"
        case .monitorTextStructure: "monitor_text_structure"
        case .monitorTransform: "monitor_transform"
        case .monitorWatcher: "monitor_watcher"
        case .none: "none"
        case .postBehavioralAnalyticsEvent: "post_behavioral_analytics_event"
        case .readCcr: "read_ccr"
        case .readFleetSecrets: "read_fleet_secrets"
        case .readIlm: "read_ilm"
        case .readPipeline: "read_pipeline"
        case .readSecurity: "read_security"
        case .readSlm: "read_slm"
        case .transportClient: "transport_client"
        case .writeConnectorSecrets: "write_connector_secrets"
        case .writeFleetSecrets: "write_fleet_secrets"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SecurityClusterPrivilege {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("all"),
                        .string("cancel_task"),
                        .string("clone_api_key"),
                        .string("create_snapshot"),
                        .string("cross_cluster_replication"),
                        .string("cross_cluster_search"),
                        .string("delegate_pki"),
                        .string("grant_api_key"),
                        .string("manage"),
                        .string("manage_api_key"),
                        .string("manage_autoscaling"),
                        .string("manage_behavioral_analytics"),
                        .string("manage_ccr"),
                        .string("manage_data_frame_transforms"),
                        .string("manage_data_stream_global_retention"),
                        .string("manage_enrich"),
                        .string("manage_esql"),
                        .string("manage_ilm"),
                        .string("manage_index_templates"),
                        .string("manage_inference"),
                        .string("manage_ingest_pipelines"),
                        .string("manage_logstash_pipelines"),
                        .string("manage_ml"),
                        .string("manage_oidc"),
                        .string("manage_own_api_key"),
                        .string("manage_pipeline"),
                        .string("manage_reindex"),
                        .string("manage_rollup"),
                        .string("manage_saml"),
                        .string("manage_search_application"),
                        .string("manage_search_query_rules"),
                        .string("manage_search_synonyms"),
                        .string("manage_security"),
                        .string("manage_service_account"),
                        .string("manage_slm"),
                        .string("manage_token"),
                        .string("manage_transform"),
                        .string("manage_user_profile"),
                        .string("manage_watcher"),
                        .string("monitor"),
                        .string("monitor_data_frame_transforms"),
                        .string("monitor_data_stream_global_retention"),
                        .string("monitor_enrich"),
                        .string("monitor_esql"),
                        .string("monitor_inference"),
                        .string("monitor_ml"),
                        .string("monitor_reindex"),
                        .string("monitor_rollup"),
                        .string("monitor_snapshot"),
                        .string("monitor_stats"),
                        .string("monitor_text_structure"),
                        .string("monitor_transform"),
                        .string("monitor_watcher"),
                        .string("none"),
                        .string("post_behavioral_analytics_event"),
                        .string("read_ccr"),
                        .string("read_fleet_secrets"),
                        .string("read_ilm"),
                        .string("read_pipeline"),
                        .string("read_security"),
                        .string("read_slm"),
                        .string("transport_client"),
                        .string("write_connector_secrets"),
                        .string("write_fleet_secrets"),
                    ].contains(json)
                {
                    return .choice(try Elastic.Elasticsearch.SecurityClusterPrivilege.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.SecurityClusterPrivilege.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SecurityClusterPrivilege {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case cancelTask
        case cloneApiKey
        case createSnapshot
        case crossClusterReplication
        case crossClusterSearch
        case delegatePki
        case grantApiKey
        case manage
        case manageApiKey
        case manageAutoscaling
        case manageBehavioralAnalytics
        case manageCcr
        case manageDataFrameTransforms
        case manageDataStreamGlobalRetention
        case manageEnrich
        case manageEsql
        case manageIlm
        case manageIndexTemplates
        case manageInference
        case manageIngestPipelines
        case manageLogstashPipelines
        case manageMl
        case manageOidc
        case manageOwnApiKey
        case managePipeline
        case manageReindex
        case manageRollup
        case manageSaml
        case manageSearchApplication
        case manageSearchQueryRules
        case manageSearchSynonyms
        case manageSecurity
        case manageServiceAccount
        case manageSlm
        case manageToken
        case manageTransform
        case manageUserProfile
        case manageWatcher
        case monitor
        case monitorDataFrameTransforms
        case monitorDataStreamGlobalRetention
        case monitorEnrich
        case monitorEsql
        case monitorInference
        case monitorMl
        case monitorReindex
        case monitorRollup
        case monitorSnapshot
        case monitorStats
        case monitorTextStructure
        case monitorTransform
        case monitorWatcher
        case none
        case postBehavioralAnalyticsEvent
        case readCcr
        case readFleetSecrets
        case readIlm
        case readPipeline
        case readSecurity
        case readSlm
        case transportClient
        case writeConnectorSecrets
        case writeFleetSecrets
        case other(String)
    }
}
