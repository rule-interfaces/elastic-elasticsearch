import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoSettingsTransport: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransportType
        @Named("type.default")
        public var typeDefault: String?
        public var features: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransportFeatures?

        public init(type: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransportType, typeDefault: String? = nil, features: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsTransportFeatures? = nil) {
            self.type = type
            self.typeDefault = typeDefault
            self.features = features
        }
    }
}
