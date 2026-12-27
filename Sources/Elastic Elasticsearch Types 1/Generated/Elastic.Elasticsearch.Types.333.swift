public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsShardPath: Hashable, Sendable, JSON.Coded {
        public var dataPath: String
        public var isCustomDataPath: Bool
        public var statePath: String

        public init(dataPath: String, isCustomDataPath: Bool, statePath: String) {
            self.dataPath = dataPath
            self.isCustomDataPath = isCustomDataPath
            self.statePath = statePath
        }
    }
}
