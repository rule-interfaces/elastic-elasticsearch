public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalRankEvalTemplate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var template: Elastic.Elasticsearch.Script

        public init(id: String, template: Elastic.Elasticsearch.Script) {
            self.id = id
            self.template = template
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchApplicationSearchApplication: Hashable, Sendable, JSON.Coded {
        public var indices: [String]
        public var name: String
        public var updatedAtMillis: Int64
        public var analyticsCollectionName: String?
        public var template: Elastic.Elasticsearch.SearchApplicationSearchApplicationTemplate?

        public init(
            indices: [String],
            name: String,
            updatedAtMillis: Int64,
            analyticsCollectionName: String? = nil,
            template: Elastic.Elasticsearch.SearchApplicationSearchApplicationTemplate? = nil
        ) {
            self.indices = indices
            self.name = name
            self.updatedAtMillis = updatedAtMillis
            self.analyticsCollectionName = analyticsCollectionName
            self.template = template
        }
    }
}
