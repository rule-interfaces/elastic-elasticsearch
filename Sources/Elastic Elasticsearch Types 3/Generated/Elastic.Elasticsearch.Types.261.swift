public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackInfoFeature: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var description: String?
        public var nativeCodeInfo: Elastic.Elasticsearch.XpackInfoNativeCodeInformation?

        public init(available: Bool, enabled: Bool, description: String? = nil, nativeCodeInfo: Elastic.Elasticsearch.XpackInfoNativeCodeInformation? = nil) {
            self.available = available
            self.enabled = enabled
            self.description = description
            self.nativeCodeInfo = nativeCodeInfo
        }
    }
}
