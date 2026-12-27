public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestNetworkDirectionProcessor: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var sourceIp: String?
        public var destinationIp: String?
        public var targetField: String?
        public var internalNetworks: [String]?
        public var internalNetworksField: String?
        public var ignoreMissing: Bool?

        public init(
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            sourceIp: String? = nil,
            destinationIp: String? = nil,
            targetField: String? = nil,
            internalNetworks: [String]? = nil,
            internalNetworksField: String? = nil,
            ignoreMissing: Bool? = nil
        ) {
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.sourceIp = sourceIp
            self.destinationIp = destinationIp
            self.targetField = targetField
            self.internalNetworks = internalNetworks
            self.internalNetworksField = internalNetworksField
            self.ignoreMissing = ignoreMissing
        }
    }
}
