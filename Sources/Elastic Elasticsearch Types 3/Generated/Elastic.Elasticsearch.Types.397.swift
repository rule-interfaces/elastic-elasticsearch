public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesCpu: Hashable, Sendable, JSON.Coded {
        public var availableProcessors: Int64?
        public var percent: Int64?
        public var sys: Elastic.Elasticsearch.Duration?
        public var sysInMillis: Int64?
        public var total: Elastic.Elasticsearch.Duration?
        public var totalInMillis: Int64?
        public var user: Elastic.Elasticsearch.Duration?
        public var userInMillis: Int64?
        public var loadAverage: [String: Double]?

        public init(
            availableProcessors: Int64? = nil,
            percent: Int64? = nil,
            sys: Elastic.Elasticsearch.Duration? = nil,
            sysInMillis: Int64? = nil,
            total: Elastic.Elasticsearch.Duration? = nil,
            totalInMillis: Int64? = nil,
            user: Elastic.Elasticsearch.Duration? = nil,
            userInMillis: Int64? = nil,
            loadAverage: [String: Double]? = nil
        ) {
            self.availableProcessors = availableProcessors
            self.percent = percent
            self.sys = sys
            self.sysInMillis = sysInMillis
            self.total = total
            self.totalInMillis = totalInMillis
            self.user = user
            self.userInMillis = userInMillis
            self.loadAverage = loadAverage
        }
    }
}
