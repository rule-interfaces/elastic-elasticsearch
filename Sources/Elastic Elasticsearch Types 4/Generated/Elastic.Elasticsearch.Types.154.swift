public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorSyncJobConnectorReference: Hashable, Sendable, JSON.Coded {
        public var configuration: [String: Elastic.Elasticsearch.ConnectorConnectorConfigProperties]
        public var filtering: Elastic.Elasticsearch.ConnectorFilteringRules
        public var id: String
        public var indexName: String
        public var serviceType: String
        public var language: String?
        public var pipeline: Elastic.Elasticsearch.ConnectorIngestPipelineParams?
        public var syncCursor: JSON?

        public init(
            configuration: [String: Elastic.Elasticsearch.ConnectorConnectorConfigProperties],
            filtering: Elastic.Elasticsearch.ConnectorFilteringRules,
            id: String,
            indexName: String,
            serviceType: String,
            language: String? = nil,
            pipeline: Elastic.Elasticsearch.ConnectorIngestPipelineParams? = nil,
            syncCursor: JSON? = nil
        ) {
            self.configuration = configuration
            self.filtering = filtering
            self.id = id
            self.indexName = indexName
            self.serviceType = serviceType
            self.language = language
            self.pipeline = pipeline
            self.syncCursor = syncCursor
        }
    }
}
