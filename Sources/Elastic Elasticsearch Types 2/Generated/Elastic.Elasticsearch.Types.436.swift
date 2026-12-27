public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoXpackMl: Hashable, Sendable, JSON.Coded {
        public var useAutoMachineMemoryPercent: Bool?

        public init(useAutoMachineMemoryPercent: Bool? = nil) {
            self.useAutoMachineMemoryPercent = useAutoMachineMemoryPercent
        }
    }
}
