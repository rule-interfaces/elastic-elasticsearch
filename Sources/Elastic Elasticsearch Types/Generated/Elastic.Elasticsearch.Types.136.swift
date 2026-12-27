import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexTemplateWithRollover: Hashable, Sendable, JSON.Coded {
        public var indexPatterns: Elastic.Elasticsearch.Names
        public var composedOf: [String]
        public var template: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesIndexTemplateSummaryWithRollover>?
        public var registryInstalled: Bool?
        public var version: Int64?
        public var priority: Int64?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var allowAutoCreate: Bool?
        public var dataStream: Elastic.Elasticsearch.IndicesIndexTemplateDataStreamConfiguration?
        public var deprecated: Bool?
        public var ignoreMissingComponentTemplates: Elastic.Elasticsearch.Names?
        public var createdDate: Elastic.Elasticsearch.DateTime?
        public var createdDateMillis: Int64?
        public var modifiedDate: Elastic.Elasticsearch.DateTime?
        public var modifiedDateMillis: Int64?

        public init(
            indexPatterns: Elastic.Elasticsearch.Names,
            composedOf: [String],
            template: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesIndexTemplateSummaryWithRollover>? = nil,
            registryInstalled: Bool? = nil,
            version: Int64? = nil,
            priority: Int64? = nil,
            meta: [String: JSON]? = nil,
            allowAutoCreate: Bool? = nil,
            dataStream: Elastic.Elasticsearch.IndicesIndexTemplateDataStreamConfiguration? = nil,
            deprecated: Bool? = nil,
            ignoreMissingComponentTemplates: Elastic.Elasticsearch.Names? = nil,
            createdDate: Elastic.Elasticsearch.DateTime? = nil,
            createdDateMillis: Int64? = nil,
            modifiedDate: Elastic.Elasticsearch.DateTime? = nil,
            modifiedDateMillis: Int64? = nil
        ) {
            self.indexPatterns = indexPatterns
            self.composedOf = composedOf
            self.template = template
            self.registryInstalled = registryInstalled
            self.version = version
            self.priority = priority
            self.meta = meta
            self.allowAutoCreate = allowAutoCreate
            self.dataStream = dataStream
            self.deprecated = deprecated
            self.ignoreMissingComponentTemplates = ignoreMissingComponentTemplates
            self.createdDate = createdDate
            self.createdDateMillis = createdDateMillis
            self.modifiedDate = modifiedDate
            self.modifiedDateMillis = modifiedDateMillis
        }
    }
}
