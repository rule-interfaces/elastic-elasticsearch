public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorSchedulingConfiguration: Hashable, Sendable, JSON.Coded {
        public var accessControl: Elastic.Elasticsearch.ConnectorConnectorScheduling?
        public var full: Elastic.Elasticsearch.ConnectorConnectorScheduling?
        public var incremental: Elastic.Elasticsearch.ConnectorConnectorScheduling?

        public init(
            accessControl: Elastic.Elasticsearch.ConnectorConnectorScheduling? = nil,
            full: Elastic.Elasticsearch.ConnectorConnectorScheduling? = nil,
            incremental: Elastic.Elasticsearch.ConnectorConnectorScheduling? = nil
        ) {
            self.accessControl = accessControl
            self.full = full
            self.incremental = incremental
        }
    }
}
