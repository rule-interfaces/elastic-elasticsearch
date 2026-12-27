public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlEsqlApproximationSettings: Hashable, Sendable, JSON.Coded {
        public var rows: Int64?
        public var confidenceLevel: Double?

        public init(rows: Int64? = nil, confidenceLevel: Double? = nil) {
            self.rows = rows
            self.confidenceLevel = confidenceLevel
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlEsqlExemplarsSettings: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var includeTimeseries: Bool?

        public init(limit: Int64? = nil, includeTimeseries: Bool? = nil) {
            self.limit = limit
            self.includeTimeseries = includeTimeseries
        }
    }
}
