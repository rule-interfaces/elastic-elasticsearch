public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsStatsProgress: Hashable, Sendable, JSON.Coded {
        public var phase: String
        public var progressPercent: Int64

        public init(phase: String, progressPercent: Int64) {
            self.phase = phase
            self.progressPercent = progressPercent
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlApiKeyAuthorization: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}
