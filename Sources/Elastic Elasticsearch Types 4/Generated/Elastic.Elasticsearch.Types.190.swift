public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestPipelineProcessorResult: Hashable, Sendable, JSON.Coded {
        public var doc: Elastic.Elasticsearch.IngestDocumentSimulation?
        public var tag: String?
        public var processorType: String?
        public var status: Elastic.Elasticsearch.IngestPipelineProcessorResult.Status?
        public var description: String?
        public var ignoredError: Elastic.Elasticsearch.ErrorCause?
        public var error: Elastic.Elasticsearch.ErrorCause?

        public init(
            doc: Elastic.Elasticsearch.IngestDocumentSimulation? = nil,
            tag: String? = nil,
            processorType: String? = nil,
            status: Elastic.Elasticsearch.IngestPipelineProcessorResult.Status? = nil,
            description: String? = nil,
            ignoredError: Elastic.Elasticsearch.ErrorCause? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil
        ) {
            self.doc = doc
            self.tag = tag
            self.processorType = processorType
            self.status = status
            self.description = description
            self.ignoredError = ignoredError
            self.error = error
        }
    }
}

extension Elastic.Elasticsearch.IngestPipelineProcessorResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "error": .error
            case "error_ignored": .errorIgnored
            case "skipped": .skipped
            case "dropped": .dropped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .error: "error"
        case .errorIgnored: "error_ignored"
        case .skipped: "skipped"
        case .dropped: "dropped"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IngestPipelineProcessorResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case errorIgnored
        case skipped
        case dropped
        case other(String)
    }
}
