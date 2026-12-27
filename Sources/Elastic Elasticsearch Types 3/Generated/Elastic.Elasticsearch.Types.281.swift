public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EqlHitsSequence: Hashable, Sendable, JSON.Coded {
        public var events: [Elastic.Elasticsearch.EqlHitsEvent]
        public var joinKeys: [JSON]?

        public init(events: [Elastic.Elasticsearch.EqlHitsEvent], joinKeys: [JSON]? = nil) {
            self.events = events
            self.joinKeys = joinKeys
        }
    }
}
