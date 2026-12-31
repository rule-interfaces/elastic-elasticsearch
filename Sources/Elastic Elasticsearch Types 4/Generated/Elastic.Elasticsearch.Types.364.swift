public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionResultHttpInput: Hashable, Sendable, JSON.Coded {
        public var request: Elastic.Elasticsearch.WatcherHttpInputRequestResult
        public var statusCode: Int64?

        public init(request: Elastic.Elasticsearch.WatcherHttpInputRequestResult, statusCode: Int64? = nil) {
            self.request = request
            self.statusCode = statusCode
        }
    }
}
