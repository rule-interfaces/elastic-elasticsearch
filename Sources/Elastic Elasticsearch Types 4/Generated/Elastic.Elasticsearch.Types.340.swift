public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherEmailAttachmentContainer: Hashable, Sendable, JSON.Coded {
        public var http: Elastic.Elasticsearch.WatcherHttpEmailAttachment?
        public var reporting: Elastic.Elasticsearch.WatcherReportingEmailAttachment?
        public var data: Elastic.Elasticsearch.WatcherDataEmailAttachment?

        public init(
            http: Elastic.Elasticsearch.WatcherHttpEmailAttachment? = nil,
            reporting: Elastic.Elasticsearch.WatcherReportingEmailAttachment? = nil,
            data: Elastic.Elasticsearch.WatcherDataEmailAttachment? = nil
        ) {
            self.http = http
            self.reporting = reporting
            self.data = data
        }
    }
}
