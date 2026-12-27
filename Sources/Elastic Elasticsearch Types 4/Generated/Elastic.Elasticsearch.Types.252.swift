public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchInnerHitsResult: Hashable, Sendable, JSON.Coded {
        public var hits: Elastic.Elasticsearch.SearchHitsMetadata

        public init(hits: Elastic.Elasticsearch.SearchHitsMetadata) {
            self.hits = hits
        }
    }
}
