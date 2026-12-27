public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherWebhookResult: Hashable, Sendable, JSON.Coded {
        public var request: Elastic.Elasticsearch.WatcherHttpInputRequestResult
        public var response: Elastic.Elasticsearch.WatcherHttpInputResponseResult?

        public init(request: Elastic.Elasticsearch.WatcherHttpInputRequestResult, response: Elastic.Elasticsearch.WatcherHttpInputResponseResult? = nil) {
            self.request = request
            self.response = response
        }
    }
}
