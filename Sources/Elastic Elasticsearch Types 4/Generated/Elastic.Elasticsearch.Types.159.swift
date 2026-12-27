public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EqlEqlHits: Hashable, Sendable, JSON.Coded {
        public var total: Elastic.Elasticsearch.SearchTotalHits?
        public var events: [Elastic.Elasticsearch.EqlHitsEvent]?
        public var sequences: [Elastic.Elasticsearch.EqlHitsSequence]?

        public init(total: Elastic.Elasticsearch.SearchTotalHits? = nil, events: [Elastic.Elasticsearch.EqlHitsEvent]? = nil, sequences: [Elastic.Elasticsearch.EqlHitsSequence]? = nil) {
            self.total = total
            self.events = events
            self.sequences = sequences
        }
    }
}
