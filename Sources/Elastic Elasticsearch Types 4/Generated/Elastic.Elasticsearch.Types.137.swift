public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperation: Hashable, Sendable, JSON.Coded {
        public var index: Elastic.Elasticsearch.BulkIndexOperation?
        public var create: Elastic.Elasticsearch.BulkCreateOperation?
        public var update: Elastic.Elasticsearch.BulkUpdateOperation?
        public var delete: Elastic.Elasticsearch.BulkDeleteOperation?

        public init(
            index: Elastic.Elasticsearch.BulkIndexOperation? = nil,
            create: Elastic.Elasticsearch.BulkCreateOperation? = nil,
            update: Elastic.Elasticsearch.BulkUpdateOperation? = nil,
            delete: Elastic.Elasticsearch.BulkDeleteOperation? = nil
        ) {
            self.index = index
            self.create = create
            self.update = update
            self.delete = delete
        }
    }
}
