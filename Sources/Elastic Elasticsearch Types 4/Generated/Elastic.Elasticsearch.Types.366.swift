public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherHttpEmailAttachment: Hashable, Sendable, JSON.Coded {
        public var contentType: String?
        public var inline: Bool?
        public var request: Elastic.Elasticsearch.WatcherHttpInputRequestDefinition?

        public init(contentType: String? = nil, inline: Bool? = nil, request: Elastic.Elasticsearch.WatcherHttpInputRequestDefinition? = nil) {
            self.contentType = contentType
            self.inline = inline
            self.request = request
        }
    }
}
