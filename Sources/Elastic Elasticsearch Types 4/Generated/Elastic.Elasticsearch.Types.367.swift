public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherReportingEmailAttachment: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var inline: Bool?
        public var retries: Int64?
        public var interval: Elastic.Elasticsearch.Duration?
        public var request: Elastic.Elasticsearch.WatcherHttpInputRequestDefinition?

        public init(url: String, inline: Bool? = nil, retries: Int64? = nil, interval: Elastic.Elasticsearch.Duration? = nil, request: Elastic.Elasticsearch.WatcherHttpInputRequestDefinition? = nil) {
            self.url = url
            self.inline = inline
            self.retries = retries
            self.interval = interval
            self.request = request
        }
    }
}
