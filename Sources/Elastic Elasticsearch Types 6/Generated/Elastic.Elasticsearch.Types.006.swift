public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchProfile: Hashable, Sendable, JSON.Coded {
        public var shards: [Elastic.Elasticsearch.SearchShardProfile]
        public var request: Elastic.Elasticsearch.SearchSearchRequestCoordinatorMetadata?

        @inline(never)
        public init(shards: [Elastic.Elasticsearch.SearchShardProfile], request: Elastic.Elasticsearch.SearchSearchRequestCoordinatorMetadata? = nil) {
            self.shards = shards
            self.request = request
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterComponentTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var componentTemplate: Elastic.Elasticsearch.ClusterComponentTemplateNodeWithRollover

        @inline(never)
        public init(name: String, componentTemplate: Elastic.Elasticsearch.ClusterComponentTemplateNodeWithRollover) {
            self.name = name
            self.componentTemplate = componentTemplate
        }
    }
}
