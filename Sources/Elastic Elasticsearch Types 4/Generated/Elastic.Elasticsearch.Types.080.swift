public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlGetMemoryStatsMemory: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]
        public var jvm: Elastic.Elasticsearch.MlGetMemoryStatsJvmStats
        public var mem: Elastic.Elasticsearch.MlGetMemoryStatsMemStats
        public var name: String
        public var roles: [String]
        public var transportAddress: String
        public var ephemeralId: String

        public init(
            attributes: [String: String],
            jvm: Elastic.Elasticsearch.MlGetMemoryStatsJvmStats,
            mem: Elastic.Elasticsearch.MlGetMemoryStatsMemStats,
            name: String,
            roles: [String],
            transportAddress: String,
            ephemeralId: String
        ) {
            self.attributes = attributes
            self.jvm = jvm
            self.mem = mem
            self.name = name
            self.roles = roles
            self.transportAddress = transportAddress
            self.ephemeralId = ephemeralId
        }
    }
}
