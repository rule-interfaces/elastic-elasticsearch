public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherSlackDynamicAttachment: Hashable, Sendable, JSON.Coded {
        public var attachmentTemplate: Elastic.Elasticsearch.WatcherSlackAttachment
        public var listPath: String

        public init(attachmentTemplate: Elastic.Elasticsearch.WatcherSlackAttachment, listPath: String) {
            self.attachmentTemplate = attachmentTemplate
            self.listPath = listPath
        }
    }
}
