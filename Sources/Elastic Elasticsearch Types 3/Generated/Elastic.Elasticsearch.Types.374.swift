public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalOrdinalsStats: Hashable, Sendable, JSON.Coded {
        public var buildTimeInMillis: Int64
        public var buildTime: String?
        public var fields: [String: Elastic.Elasticsearch.GlobalOrdinalFieldStats]?

        public init(buildTimeInMillis: Int64, buildTime: String? = nil, fields: [String: Elastic.Elasticsearch.GlobalOrdinalFieldStats]? = nil) {
            self.buildTimeInMillis = buildTimeInMillis
            self.buildTime = buildTime
            self.fields = fields
        }
    }
}
