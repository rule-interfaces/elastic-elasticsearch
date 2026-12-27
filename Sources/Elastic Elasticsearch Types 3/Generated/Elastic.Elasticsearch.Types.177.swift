public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorSyncRulesFeature: Hashable, Sendable, JSON.Coded {
        public var advanced: Elastic.Elasticsearch.ConnectorFeatureEnabled?
        public var basic: Elastic.Elasticsearch.ConnectorFeatureEnabled?

        public init(advanced: Elastic.Elasticsearch.ConnectorFeatureEnabled? = nil, basic: Elastic.Elasticsearch.ConnectorFeatureEnabled? = nil) {
            self.advanced = advanced
            self.basic = basic
        }
    }
}
