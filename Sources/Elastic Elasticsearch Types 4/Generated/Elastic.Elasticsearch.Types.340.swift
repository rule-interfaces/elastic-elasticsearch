public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherSlackMessage: Hashable, Sendable, JSON.Coded {
        public var attachments: [Elastic.Elasticsearch.WatcherSlackAttachment]
        public var from: String
        public var text: String
        public var to: [String]
        public var dynamicAttachments: Elastic.Elasticsearch.WatcherSlackDynamicAttachment?
        public var icon: String?

        public init(
            attachments: [Elastic.Elasticsearch.WatcherSlackAttachment],
            from: String,
            text: String,
            to: [String],
            dynamicAttachments: Elastic.Elasticsearch.WatcherSlackDynamicAttachment? = nil,
            icon: String? = nil
        ) {
            self.attachments = attachments
            self.from = from
            self.text = text
            self.to = to
            self.dynamicAttachments = dynamicAttachments
            self.icon = icon
        }
    }
}
