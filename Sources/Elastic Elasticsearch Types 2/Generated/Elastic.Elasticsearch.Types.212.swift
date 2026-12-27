import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageEsqlTook: Hashable, Sendable, JSON.Coded {
        @Named("lt_10ms")
        public var lt10Ms: Int64
        @Named("lt_100ms")
        public var lt100Ms: Int64
        @Named("lt_1s")
        public var lt1S: Int64
        @Named("lt_10s")
        public var lt10S: Int64
        @Named("lt_1m")
        public var lt1M: Int64
        @Named("lt_10m")
        public var lt10M: Int64
        @Named("lt_1h")
        public var lt1H: Int64
        @Named("lt_10h")
        public var lt10H: Int64
        @Named("lt_1d")
        public var lt1D: Int64
        @Named("gt_1d")
        public var gt1D: Int64

        public init(lt10Ms: Int64, lt100Ms: Int64, lt1S: Int64, lt10S: Int64, lt1M: Int64, lt10M: Int64, lt1H: Int64, lt10H: Int64, lt1D: Int64, gt1D: Int64) {
            self.lt10Ms = lt10Ms
            self.lt100Ms = lt100Ms
            self.lt1S = lt1S
            self.lt10S = lt10S
            self.lt1M = lt1M
            self.lt10M = lt10M
            self.lt1H = lt1H
            self.lt10H = lt10H
            self.lt1D = lt1D
            self.gt1D = gt1D
        }
    }
}
