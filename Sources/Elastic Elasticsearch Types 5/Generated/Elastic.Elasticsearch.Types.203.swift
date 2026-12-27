public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestUserAgentProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var ignoreMissing: Bool?
        public var regexFile: String?
        public var targetField: String?
        public var properties: [Elastic.Elasticsearch.IngestUserAgentProcessor.Properties]?
        public var extractDeviceType: Bool?

        public init(
            field: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            ignoreMissing: Bool? = nil,
            regexFile: String? = nil,
            targetField: String? = nil,
            properties: [Elastic.Elasticsearch.IngestUserAgentProcessor.Properties]? = nil,
            extractDeviceType: Bool? = nil
        ) {
            self.field = field
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.ignoreMissing = ignoreMissing
            self.regexFile = regexFile
            self.targetField = targetField
            self.properties = properties
            self.extractDeviceType = extractDeviceType
        }
    }
}

extension Elastic.Elasticsearch.IngestUserAgentProcessor.Properties {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "name": .name
            case "os": .os
            case "device": .device
            case "original": .original
            case "version": .version
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .name: "name"
        case .os: "os"
        case .device: "device"
        case .original: "original"
        case .version: "version"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IngestUserAgentProcessor {
    public enum Properties: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case os
        case device
        case original
        case version
        case other(String)
    }
}
