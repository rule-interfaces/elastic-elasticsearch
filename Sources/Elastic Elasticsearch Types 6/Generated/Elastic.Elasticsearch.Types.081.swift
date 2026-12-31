import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterComponentTemplateNodeWithRollover: Hashable, Sendable, JSON.Coded {
        public var template: Elastic.Elasticsearch.ClusterComponentTemplateSummaryRes
        public var version: Int64?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var deprecated: Bool?
        public var createdDate: Elastic.Elasticsearch.DateTime?
        public var createdDateMillis: Int64?
        public var modifiedDate: Elastic.Elasticsearch.DateTime?
        public var modifiedDateMillis: Int64?

        @inline(never)
        public init(
            template: Elastic.Elasticsearch.ClusterComponentTemplateSummaryRes,
            version: Int64? = nil,
            meta: [String: JSON]? = nil,
            deprecated: Bool? = nil,
            createdDate: Elastic.Elasticsearch.DateTime? = nil,
            createdDateMillis: Int64? = nil,
            modifiedDate: Elastic.Elasticsearch.DateTime? = nil,
            modifiedDateMillis: Int64? = nil
        ) {
            self.template = template
            self.version = version
            self.meta = meta
            self.deprecated = deprecated
            self.createdDate = createdDate
            self.createdDateMillis = createdDateMillis
            self.modifiedDate = modifiedDate
            self.modifiedDateMillis = modifiedDateMillis
        }
    }
}
