public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportRepositoryIntegrityIndicatorDetails: Hashable, Sendable, JSON.Coded {
        public var totalRepositories: Int64?
        public var corruptedRepositories: Int64?
        public var corrupted: [String]?

        public init(totalRepositories: Int64? = nil, corruptedRepositories: Int64? = nil, corrupted: [String]? = nil) {
            self.totalRepositories = totalRepositories
            self.corruptedRepositories = corruptedRepositories
            self.corrupted = corrupted
        }
    }
}
