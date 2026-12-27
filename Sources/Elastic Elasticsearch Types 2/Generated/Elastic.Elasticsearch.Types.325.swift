public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageEqlFeaturesPipes: Hashable, Sendable, JSON.Coded {
        public var pipeTail: Int64
        public var pipeHead: Int64

        public init(pipeTail: Int64, pipeHead: Int64) {
            self.pipeTail = pipeTail
            self.pipeHead = pipeHead
        }
    }
}
