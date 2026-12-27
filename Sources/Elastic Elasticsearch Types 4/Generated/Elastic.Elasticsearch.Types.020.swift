public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorConnectorFeatures: Hashable, Sendable, JSON.Coded {
        public var documentLevelSecurity: Elastic.Elasticsearch.ConnectorFeatureEnabled?
        public var incrementalSync: Elastic.Elasticsearch.ConnectorFeatureEnabled?
        public var nativeConnectorApiKeys: Elastic.Elasticsearch.ConnectorFeatureEnabled?
        public var syncRules: Elastic.Elasticsearch.ConnectorSyncRulesFeature?

        public init(
            documentLevelSecurity: Elastic.Elasticsearch.ConnectorFeatureEnabled? = nil,
            incrementalSync: Elastic.Elasticsearch.ConnectorFeatureEnabled? = nil,
            nativeConnectorApiKeys: Elastic.Elasticsearch.ConnectorFeatureEnabled? = nil,
            syncRules: Elastic.Elasticsearch.ConnectorSyncRulesFeature? = nil
        ) {
            self.documentLevelSecurity = documentLevelSecurity
            self.incrementalSync = incrementalSync
            self.nativeConnectorApiKeys = nativeConnectorApiKeys
            self.syncRules = syncRules
        }
    }
}
