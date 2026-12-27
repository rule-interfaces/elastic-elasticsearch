public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestCommunityIDProcessor: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var sourceIp: String?
        public var sourcePort: String?
        public var destinationIp: String?
        public var destinationPort: String?
        public var ianaNumber: String?
        public var icmpType: String?
        public var icmpCode: String?
        public var transport: String?
        public var targetField: String?
        public var seed: Int64?
        public var ignoreMissing: Bool?

        public init(
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            sourceIp: String? = nil,
            sourcePort: String? = nil,
            destinationIp: String? = nil,
            destinationPort: String? = nil,
            ianaNumber: String? = nil,
            icmpType: String? = nil,
            icmpCode: String? = nil,
            transport: String? = nil,
            targetField: String? = nil,
            seed: Int64? = nil,
            ignoreMissing: Bool? = nil
        ) {
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.sourceIp = sourceIp
            self.sourcePort = sourcePort
            self.destinationIp = destinationIp
            self.destinationPort = destinationPort
            self.ianaNumber = ianaNumber
            self.icmpType = icmpType
            self.icmpCode = icmpCode
            self.transport = transport
            self.targetField = targetField
            self.seed = seed
            self.ignoreMissing = ignoreMissing
        }
    }
}
