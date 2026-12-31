public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEndpointMetadataHeuristics: Hashable, Sendable, JSON.Coded {
        public var properties: [String]
        public var status: Elastic.Elasticsearch.InferenceEndpointMetadataHeuristics.Status?
        public var releaseDate: String?
        public var endOfLifeDate: String?

        public init(properties: [String], status: Elastic.Elasticsearch.InferenceEndpointMetadataHeuristics.Status? = nil, releaseDate: String? = nil, endOfLifeDate: String? = nil) {
            self.properties = properties
            self.status = status
            self.releaseDate = releaseDate
            self.endOfLifeDate = endOfLifeDate
        }
    }
}

extension Elastic.Elasticsearch.InferenceEndpointMetadataHeuristics.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "beta": .beta
            case "preview": .preview
            case "ga": .ga
            case "deprecated": .deprecated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .beta: "beta"
        case .preview: "preview"
        case .ga: "ga"
        case .deprecated: "deprecated"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceEndpointMetadataHeuristics {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beta
        case preview
        case ga
        case deprecated
        case other(String)
    }
}
