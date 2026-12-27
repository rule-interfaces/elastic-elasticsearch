public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesFieldUsageStatsShardsStats: Hashable, Sendable, JSON.Coded {
        public var allFields: Elastic.Elasticsearch.IndicesFieldUsageStatsFieldSummary
        public var fields: [String: Elastic.Elasticsearch.IndicesFieldUsageStatsFieldSummary]

        public init(allFields: Elastic.Elasticsearch.IndicesFieldUsageStatsFieldSummary, fields: [String: Elastic.Elasticsearch.IndicesFieldUsageStatsFieldSummary]) {
            self.allFields = allFields
            self.fields = fields
        }
    }
}
