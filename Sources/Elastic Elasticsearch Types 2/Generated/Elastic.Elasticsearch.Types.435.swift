import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoSettingsTransportFeatures: Hashable, Sendable, JSON.Coded {
        @Named("x-pack")
        public var xPack: String

        public init(xPack: String) {
            self.xPack = xPack
        }
    }
}
