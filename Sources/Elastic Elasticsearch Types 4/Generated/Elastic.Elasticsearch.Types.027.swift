import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlAsyncEsqlResult: Hashable, Sendable, JSON.Coded {
        public var columns: [Elastic.Elasticsearch.EsqlEsqlColumnInfo]
        public var values: [[Elastic.Elasticsearch.FieldValue]]
        public var isRunning: Bool
        public var took: Int64?
        public var isPartial: Bool?
        public var allColumns: [Elastic.Elasticsearch.EsqlEsqlColumnInfo]?
        @Named("_clusters")
        public var clusters: Elastic.Elasticsearch.EsqlEsqlClusterInfo?
        public var profile: JSON?
        public var id: String?

        public init(
            columns: [Elastic.Elasticsearch.EsqlEsqlColumnInfo],
            values: [[Elastic.Elasticsearch.FieldValue]],
            isRunning: Bool,
            took: Int64? = nil,
            isPartial: Bool? = nil,
            allColumns: [Elastic.Elasticsearch.EsqlEsqlColumnInfo]? = nil,
            clusters: Elastic.Elasticsearch.EsqlEsqlClusterInfo? = nil,
            profile: JSON? = nil,
            id: String? = nil
        ) {
            self.columns = columns
            self.values = values
            self.isRunning = isRunning
            self.took = took
            self.isPartial = isPartial
            self.allColumns = allColumns
            self.clusters = clusters
            self.profile = profile
            self.id = id
        }
    }
}
