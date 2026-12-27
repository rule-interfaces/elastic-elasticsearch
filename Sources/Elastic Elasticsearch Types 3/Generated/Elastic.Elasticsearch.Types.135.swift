public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageEsql: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var features: [String: Int64]
        public var queries: [String: Elastic.Elasticsearch.XpackUsageEsqlQueries]
        public var functions: [String: Int64]
        public var settings: [String: Int64]
        public var took: Elastic.Elasticsearch.XpackUsageEsqlTook
        public var resolvedSettings: [String: [String: Int64]]
        public var viewSettings: [String: Int64]
        public var viewResolvedSettings: [String: [String: Int64]]

        public init(
            available: Bool,
            enabled: Bool,
            features: [String: Int64],
            queries: [String: Elastic.Elasticsearch.XpackUsageEsqlQueries],
            functions: [String: Int64],
            settings: [String: Int64],
            took: Elastic.Elasticsearch.XpackUsageEsqlTook,
            resolvedSettings: [String: [String: Int64]],
            viewSettings: [String: Int64],
            viewResolvedSettings: [String: [String: Int64]]
        ) {
            self.available = available
            self.enabled = enabled
            self.features = features
            self.queries = queries
            self.functions = functions
            self.settings = settings
            self.took = took
            self.resolvedSettings = resolvedSettings
            self.viewSettings = viewSettings
            self.viewResolvedSettings = viewResolvedSettings
        }
    }
}
