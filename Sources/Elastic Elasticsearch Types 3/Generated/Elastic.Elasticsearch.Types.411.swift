public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherSlackAttachment: Hashable, Sendable, JSON.Coded {
        public var authorName: String
        public var title: String
        public var authorIcon: String?
        public var authorLink: String?
        public var color: String?
        public var fallback: String?
        public var fields: [Elastic.Elasticsearch.WatcherSlackAttachmentField]?
        public var footer: String?
        public var footerIcon: String?
        public var imageUrl: String?
        public var pretext: String?
        public var text: String?
        public var thumbUrl: String?
        public var titleLink: String?
        public var ts: Int64?

        public init(
            authorName: String,
            title: String,
            authorIcon: String? = nil,
            authorLink: String? = nil,
            color: String? = nil,
            fallback: String? = nil,
            fields: [Elastic.Elasticsearch.WatcherSlackAttachmentField]? = nil,
            footer: String? = nil,
            footerIcon: String? = nil,
            imageUrl: String? = nil,
            pretext: String? = nil,
            text: String? = nil,
            thumbUrl: String? = nil,
            titleLink: String? = nil,
            ts: Int64? = nil
        ) {
            self.authorName = authorName
            self.title = title
            self.authorIcon = authorIcon
            self.authorLink = authorLink
            self.color = color
            self.fallback = fallback
            self.fields = fields
            self.footer = footer
            self.footerIcon = footerIcon
            self.imageUrl = imageUrl
            self.pretext = pretext
            self.text = text
            self.thumbUrl = thumbUrl
            self.titleLink = titleLink
            self.ts = ts
        }
    }
}
