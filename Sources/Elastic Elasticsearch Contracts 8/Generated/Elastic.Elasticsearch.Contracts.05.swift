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
    public struct FindStructure: FindStructure.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery,
                _ request: [JSON]
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.FindStructure.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindStructure: HTTP.Interface {}

extension ElasticElasticsearchContracts8.TextStructure.FindStructure.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_text_structure/find_structure"
        HTTP.Query.form(ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.lines(JSON.self)
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindStructure {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var charset: String?
        public var columnNames: ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery.ColumnNames?
        public var delimiter: String?
        public var ecsCompatibility: String?
        public var explain: Bool?
        public var format: ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery.Format?
        public var grokPattern: String?
        public var hasHeaderRow: Bool?
        public var lineMergeSizeLimit: Int64?
        public var linesToSample: Int64?
        public var quote: String?
        public var shouldTrimFields: Bool?
        public var shouldParseRecursively: Bool?
        public var timeout: String?
        public var timestampField: String?
        public var timestampFormat: String?

        public init(
            charset: String? = nil,
            columnNames: ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery.ColumnNames? = nil,
            delimiter: String? = nil,
            ecsCompatibility: String? = nil,
            explain: Bool? = nil,
            format: ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery.Format? = nil,
            grokPattern: String? = nil,
            hasHeaderRow: Bool? = nil,
            lineMergeSizeLimit: Int64? = nil,
            linesToSample: Int64? = nil,
            quote: String? = nil,
            shouldTrimFields: Bool? = nil,
            shouldParseRecursively: Bool? = nil,
            timeout: String? = nil,
            timestampField: String? = nil,
            timestampFormat: String? = nil
        ) {
            self.charset = charset
            self.columnNames = columnNames
            self.delimiter = delimiter
            self.ecsCompatibility = ecsCompatibility
            self.explain = explain
            self.format = format
            self.grokPattern = grokPattern
            self.hasHeaderRow = hasHeaderRow
            self.lineMergeSizeLimit = lineMergeSizeLimit
            self.linesToSample = linesToSample
            self.quote = quote
            self.shouldTrimFields = shouldTrimFields
            self.shouldParseRecursively = shouldParseRecursively
            self.timeout = timeout
            self.timestampField = timestampField
            self.timestampFormat = timestampFormat
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindStructure {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.TextStructure.FindStructure.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var charset: String
        public var hasByteOrderMarker: Bool
        public var format: String
        public var fieldStats: [String: Elastic.Elasticsearch.TextStructureFieldStat]
        public var sampleStart: String
        public var numMessagesAnalyzed: Int64
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping
        public var needClientTimezone: Bool
        public var numLinesAnalyzed: Int64
        public var ingestPipeline: Elastic.Elasticsearch.IngestPipelineConfig
        public var hasHeaderRow: Bool?
        public var quote: String?
        public var delimiter: String?
        public var columnNames: [String]?
        public var explanation: [String]?
        public var grokPattern: String?
        public var multilineStartPattern: String?
        public var excludeLinesPattern: String?
        public var javaTimestampFormats: [String]?
        public var jodaTimestampFormats: [String]?
        public var timestampField: String?
        public var shouldTrimFields: Bool?

        @inline(never)
        public init(
            charset: String,
            hasByteOrderMarker: Bool,
            format: String,
            fieldStats: [String: Elastic.Elasticsearch.TextStructureFieldStat],
            sampleStart: String,
            numMessagesAnalyzed: Int64,
            mappings: Elastic.Elasticsearch.MappingTypeMapping,
            needClientTimezone: Bool,
            numLinesAnalyzed: Int64,
            ingestPipeline: Elastic.Elasticsearch.IngestPipelineConfig,
            hasHeaderRow: Bool? = nil,
            quote: String? = nil,
            delimiter: String? = nil,
            columnNames: [String]? = nil,
            explanation: [String]? = nil,
            grokPattern: String? = nil,
            multilineStartPattern: String? = nil,
            excludeLinesPattern: String? = nil,
            javaTimestampFormats: [String]? = nil,
            jodaTimestampFormats: [String]? = nil,
            timestampField: String? = nil,
            shouldTrimFields: Bool? = nil
        ) {
            self.charset = charset
            self.hasByteOrderMarker = hasByteOrderMarker
            self.format = format
            self.fieldStats = fieldStats
            self.sampleStart = sampleStart
            self.numMessagesAnalyzed = numMessagesAnalyzed
            self.mappings = mappings
            self.needClientTimezone = needClientTimezone
            self.numLinesAnalyzed = numLinesAnalyzed
            self.ingestPipeline = ingestPipeline
            self.hasHeaderRow = hasHeaderRow
            self.quote = quote
            self.delimiter = delimiter
            self.columnNames = columnNames
            self.explanation = explanation
            self.grokPattern = grokPattern
            self.multilineStartPattern = multilineStartPattern
            self.excludeLinesPattern = excludeLinesPattern
            self.javaTimestampFormats = javaTimestampFormats
            self.jodaTimestampFormats = jodaTimestampFormats
            self.timestampField = timestampField
            self.shouldTrimFields = shouldTrimFields
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery.ColumnNames {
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

extension ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery.Format {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery {
    public indirect enum ColumnNames: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ndjson
        case xml
        case delimited
        case semiStructuredText = "semi_structured_text"
    }
}
