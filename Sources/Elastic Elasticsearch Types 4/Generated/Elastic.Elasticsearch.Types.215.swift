public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupGetRollupCapsRollupCapabilitySummary: Hashable, Sendable, JSON.Coded {
        public var fields: [String: [Elastic.Elasticsearch.RollupGetRollupCapsRollupFieldSummary]]
        public var indexPattern: String
        public var jobId: String
        public var rollupIndex: String

        public init(fields: [String: [Elastic.Elasticsearch.RollupGetRollupCapsRollupFieldSummary]], indexPattern: String, jobId: String, rollupIndex: String) {
            self.fields = fields
            self.indexPattern = indexPattern
            self.jobId = jobId
            self.rollupIndex = rollupIndex
        }
    }
}
