public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchApplicationSearchApplicationTemplate: Hashable, Sendable, JSON.Coded {
        public var script: Elastic.Elasticsearch.Script

        public init(script: Elastic.Elasticsearch.Script) {
            self.script = script
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchShardsShardStoreIndex: Hashable, Sendable, JSON.Coded {
        public var aliases: [String]?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(aliases: [String]? = nil, filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.aliases = aliases
            self.filter = filter
        }
    }
}
