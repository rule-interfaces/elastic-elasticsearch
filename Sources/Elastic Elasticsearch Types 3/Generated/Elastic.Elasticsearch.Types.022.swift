public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexSettingBlocks: Hashable, Sendable, JSON.Coded {
        public var readOnly: Elastic.Elasticsearch.Stringifiedboolean?
        public var readOnlyAllowDelete: Elastic.Elasticsearch.Stringifiedboolean?
        public var read: Elastic.Elasticsearch.Stringifiedboolean?
        public var write: Elastic.Elasticsearch.Stringifiedboolean?
        public var metadata: Elastic.Elasticsearch.Stringifiedboolean?

        public init(
            readOnly: Elastic.Elasticsearch.Stringifiedboolean? = nil,
            readOnlyAllowDelete: Elastic.Elasticsearch.Stringifiedboolean? = nil,
            read: Elastic.Elasticsearch.Stringifiedboolean? = nil,
            write: Elastic.Elasticsearch.Stringifiedboolean? = nil,
            metadata: Elastic.Elasticsearch.Stringifiedboolean? = nil
        ) {
            self.readOnly = readOnly
            self.readOnlyAllowDelete = readOnlyAllowDelete
            self.read = read
            self.write = write
            self.metadata = metadata
        }
    }
}
