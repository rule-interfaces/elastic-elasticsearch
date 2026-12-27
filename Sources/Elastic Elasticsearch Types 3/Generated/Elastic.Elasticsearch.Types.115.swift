public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchApplicationAnalyticsCollection: Hashable, Sendable, JSON.Coded {
        public var eventDataStream: Elastic.Elasticsearch.SearchApplicationEventDataStream

        public init(eventDataStream: Elastic.Elasticsearch.SearchApplicationEventDataStream) {
            self.eventDataStream = eventDataStream
        }
    }
}
