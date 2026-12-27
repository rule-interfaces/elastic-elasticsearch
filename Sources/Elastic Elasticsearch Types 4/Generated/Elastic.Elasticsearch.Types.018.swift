public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorFilteringConfig: Hashable, Sendable, JSON.Coded {
        public var active: Elastic.Elasticsearch.ConnectorFilteringRules
        public var draft: Elastic.Elasticsearch.ConnectorFilteringRules
        public var domain: String?

        public init(active: Elastic.Elasticsearch.ConnectorFilteringRules, draft: Elastic.Elasticsearch.ConnectorFilteringRules, domain: String? = nil) {
            self.active = active
            self.draft = draft
            self.domain = domain
        }
    }
}
