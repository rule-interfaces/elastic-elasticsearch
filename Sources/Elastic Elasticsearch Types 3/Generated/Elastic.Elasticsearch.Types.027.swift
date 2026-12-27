public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesModifyDataStreamAction: Hashable, Sendable, JSON.Coded {
        public var addBackingIndex: Elastic.Elasticsearch.IndicesModifyDataStreamIndexAndDataStreamAction?
        public var removeBackingIndex: Elastic.Elasticsearch.IndicesModifyDataStreamIndexAndDataStreamAction?
        public var deleteBackingIndex: Elastic.Elasticsearch.IndicesModifyDataStreamIndexAndDataStreamAction?

        public init(
            addBackingIndex: Elastic.Elasticsearch.IndicesModifyDataStreamIndexAndDataStreamAction? = nil,
            removeBackingIndex: Elastic.Elasticsearch.IndicesModifyDataStreamIndexAndDataStreamAction? = nil,
            deleteBackingIndex: Elastic.Elasticsearch.IndicesModifyDataStreamIndexAndDataStreamAction? = nil
        ) {
            self.addBackingIndex = addBackingIndex
            self.removeBackingIndex = removeBackingIndex
            self.deleteBackingIndex = deleteBackingIndex
        }
    }
}
