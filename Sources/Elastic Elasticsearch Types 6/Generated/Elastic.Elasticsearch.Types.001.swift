public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncSearchAsyncSearchDocumentResponseBase: Hashable, Sendable, JSON.Coded {
        public var isPartial: Bool
        public var isRunning: Bool
        public var expirationTimeInMillis: Int64
        public var startTimeInMillis: Int64
        public var response: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.AsyncSearchAsyncSearch>
        public var id: String?
        public var expirationTime: Elastic.Elasticsearch.DateTime?
        public var startTime: Elastic.Elasticsearch.DateTime?
        public var completionTime: Elastic.Elasticsearch.DateTime?
        public var completionTimeInMillis: Int64?
        public var error: Elastic.Elasticsearch.ErrorCause?

        public init(
            isPartial: Bool,
            isRunning: Bool,
            expirationTimeInMillis: Int64,
            startTimeInMillis: Int64,
            response: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.AsyncSearchAsyncSearch>,
            id: String? = nil,
            expirationTime: Elastic.Elasticsearch.DateTime? = nil,
            startTime: Elastic.Elasticsearch.DateTime? = nil,
            completionTime: Elastic.Elasticsearch.DateTime? = nil,
            completionTimeInMillis: Int64? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil
        ) {
            self.isPartial = isPartial
            self.isRunning = isRunning
            self.expirationTimeInMillis = expirationTimeInMillis
            self.startTimeInMillis = startTimeInMillis
            self.response = response
            self.id = id
            self.expirationTime = expirationTime
            self.startTime = startTime
            self.completionTime = completionTime
            self.completionTimeInMillis = completionTimeInMillis
            self.error = error
        }
    }
}
