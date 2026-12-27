public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DanglingIndicesListDanglingIndicesDanglingIndex: Hashable, Sendable, JSON.Coded {
        public var indexName: String
        public var indexUuid: String
        public var creationDateMillis: Int64
        public var nodeIds: Elastic.Elasticsearch.Ids

        public init(indexName: String, indexUuid: String, creationDateMillis: Int64, nodeIds: Elastic.Elasticsearch.Ids) {
            self.indexName = indexName
            self.indexUuid = indexUuid
            self.creationDateMillis = creationDateMillis
            self.nodeIds = nodeIds
        }
    }
}
