public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts8.TextStructure {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FindFieldStructure: FindFieldStructure.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure: HTTP.Interface {}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_text_structure/find_field_structure"
        HTTP.Query.form(ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var field: String
        public var index: String
        public var columnNames: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.ColumnNames?
        public var delimiter: String?
        public var documentsToSample: Int64?
        public var ecsCompatibility: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.EcsCompatibility?
        public var explain: Bool?
        public var format: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.Format?
        public var grokPattern: String?
        public var quote: String?
        public var shouldTrimFields: Bool?
        public var shouldParseRecursively: Bool?
        public var timeout: String?
        public var timestampField: String?
        public var timestampFormat: String?

        public init(
            field: String,
            index: String,
            columnNames: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.ColumnNames? = nil,
            delimiter: String? = nil,
            documentsToSample: Int64? = nil,
            ecsCompatibility: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.EcsCompatibility? = nil,
            explain: Bool? = nil,
            format: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.Format? = nil,
            grokPattern: String? = nil,
            quote: String? = nil,
            shouldTrimFields: Bool? = nil,
            shouldParseRecursively: Bool? = nil,
            timeout: String? = nil,
            timestampField: String? = nil,
            timestampFormat: String? = nil
        ) {
            self.field = field
            self.index = index
            self.columnNames = columnNames
            self.delimiter = delimiter
            self.documentsToSample = documentsToSample
            self.ecsCompatibility = ecsCompatibility
            self.explain = explain
            self.format = format
            self.grokPattern = grokPattern
            self.quote = quote
            self.shouldTrimFields = shouldTrimFields
            self.shouldParseRecursively = shouldParseRecursively
            self.timeout = timeout
            self.timestampField = timestampField
            self.timestampFormat = timestampFormat
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var charset: String
        public var fieldStats: [String: Elastic.Elasticsearch.TextStructureFieldStat]
        public var format: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply.Get.Format
        public var ingestPipeline: Elastic.Elasticsearch.IngestPipelineConfig
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping
        public var needClientTimezone: Bool
        public var numLinesAnalyzed: Int64
        public var numMessagesAnalyzed: Int64
        public var sampleStart: String
        public var ecsCompatibility: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply.Get.EcsCompatibility?
        public var grokPattern: String?
        public var javaTimestampFormats: [String]?
        public var jodaTimestampFormats: [String]?
        public var multilineStartPattern: String?
        public var timestampField: String?

        public init(
            charset: String,
            fieldStats: [String: Elastic.Elasticsearch.TextStructureFieldStat],
            format: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply.Get.Format,
            ingestPipeline: Elastic.Elasticsearch.IngestPipelineConfig,
            mappings: Elastic.Elasticsearch.MappingTypeMapping,
            needClientTimezone: Bool,
            numLinesAnalyzed: Int64,
            numMessagesAnalyzed: Int64,
            sampleStart: String,
            ecsCompatibility: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply.Get.EcsCompatibility? = nil,
            grokPattern: String? = nil,
            javaTimestampFormats: [String]? = nil,
            jodaTimestampFormats: [String]? = nil,
            multilineStartPattern: String? = nil,
            timestampField: String? = nil
        ) {
            self.charset = charset
            self.fieldStats = fieldStats
            self.format = format
            self.ingestPipeline = ingestPipeline
            self.mappings = mappings
            self.needClientTimezone = needClientTimezone
            self.numLinesAnalyzed = numLinesAnalyzed
            self.numMessagesAnalyzed = numMessagesAnalyzed
            self.sampleStart = sampleStart
            self.ecsCompatibility = ecsCompatibility
            self.grokPattern = grokPattern
            self.javaTimestampFormats = javaTimestampFormats
            self.jodaTimestampFormats = jodaTimestampFormats
            self.multilineStartPattern = multilineStartPattern
            self.timestampField = timestampField
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.ColumnNames {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.EcsCompatibility {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery {
    public indirect enum ColumnNames: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery {
    public enum EcsCompatibility: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disabled
        case v1
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case delimited
        case ndjson
        case semiStructuredText = "semi_structured_text"
        case xml
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply.Get.EcsCompatibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "v1": .v1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .v1: "v1"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply.Get.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delimited": .delimited
            case "ndjson": .ndjson
            case "semi_structured_text": .semiStructuredText
            case "xml": .xml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delimited: "delimited"
        case .ndjson: "ndjson"
        case .semiStructuredText: "semi_structured_text"
        case .xml: "xml"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply.Get {
    public enum EcsCompatibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case v1
        case other(String)
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply.Get {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delimited
        case ndjson
        case semiStructuredText
        case xml
        case other(String)
    }
}
