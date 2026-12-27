import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts3.Stats.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Stats.Reply.GetQuery
            func get(
                metric: String,
                _ query: ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Stats.Reply.GetMetric
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Stats.Reply.GetIndexQuery
            func get(
                index: String,
                metric: String,
                _ query: ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Stats.Reply.GetIndexMetric
        }
    }
}

extension ElasticElasticsearchContracts3.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_stats"
        HTTP.Query.form(ElasticElasticsearchContracts3.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Stats.GetMetric: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_stats"
        \.metric
        HTTP.Query.form(ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Stats.GetIndexQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias/{}",
            "_async_search/{}",
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/_stats",
            "_data_stream/{}",
            "_enrich/_stats",
            "_health_report/{}",
            "_index_template/{}",
            "_inference/{}",
            "_info/{}",
            "_nodes/{}",
            "_query_rules/{}",
            "_reindex/{}",
            "_scripts/{}",
            "_settings/{}",
            "_snapshot/{}",
            "_stats/{}",
            "_synonyms/{}",
            "_tasks/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_stats"
        HTTP.Query.form(ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Stats.GetIndexMetric: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_data_stream/{}/_lifecycle",
            "_data_stream/{}/_mappings",
            "_data_stream/{}/_options",
            "_data_stream/{}/_settings",
            "_data_stream/{}/_stats",
            "_inference/{}/_all",
            "_inference/{}/{}",
            "_ingest/{}/_simulate",
            "_nodes/{}/_repositories_metering",
            "_nodes/{}/hot_threads",
            "_nodes/{}/stats",
            "_nodes/{}/usage",
            "_nodes/{}/{}",
            "_snapshot/{}/_status",
            "_snapshot/{}/{}",
            "_synonyms/{}/{}",
            "_transform/{}/_preview",
            "_transform/{}/_stats"
        )
        \.index
        "_stats"
        \.metric
        HTTP.Query.form(ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var completionFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var fielddataFields: Elastic.Elasticsearch.FieldsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var forbidClosedIndices: Bool?
        public var groups: ElasticElasticsearchContracts3.Stats.Request.GetQuery.Groups?
        public var includeAutoCalibration: Bool?
        public var includeSegmentFileSizes: Bool?
        public var includeUnloadedSegments: Bool?
        public var level: ElasticElasticsearchContracts3.Stats.Request.GetQuery.Level?

        public init(
            completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            forbidClosedIndices: Bool? = nil,
            groups: ElasticElasticsearchContracts3.Stats.Request.GetQuery.Groups? = nil,
            includeAutoCalibration: Bool? = nil,
            includeSegmentFileSizes: Bool? = nil,
            includeUnloadedSegments: Bool? = nil,
            level: ElasticElasticsearchContracts3.Stats.Request.GetQuery.Level? = nil
        ) {
            self.completionFields = completionFields
            self.expandWildcards = expandWildcards
            self.fielddataFields = fielddataFields
            self.fields = fields
            self.forbidClosedIndices = forbidClosedIndices
            self.groups = groups
            self.includeAutoCalibration = includeAutoCalibration
            self.includeSegmentFileSizes = includeSegmentFileSizes
            self.includeUnloadedSegments = includeUnloadedSegments
            self.level = level
        }
    }
}

extension ElasticElasticsearchContracts3.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMetricQuery: Hashable, Sendable, Form.Coded {
        public var completionFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var fielddataFields: Elastic.Elasticsearch.FieldsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var forbidClosedIndices: Bool?
        public var groups: ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery.Groups?
        public var includeAutoCalibration: Bool?
        public var includeSegmentFileSizes: Bool?
        public var includeUnloadedSegments: Bool?
        public var level: ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery.Level?

        public init(
            completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            forbidClosedIndices: Bool? = nil,
            groups: ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery.Groups? = nil,
            includeAutoCalibration: Bool? = nil,
            includeSegmentFileSizes: Bool? = nil,
            includeUnloadedSegments: Bool? = nil,
            level: ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery.Level? = nil
        ) {
            self.completionFields = completionFields
            self.expandWildcards = expandWildcards
            self.fielddataFields = fielddataFields
            self.fields = fields
            self.forbidClosedIndices = forbidClosedIndices
            self.groups = groups
            self.includeAutoCalibration = includeAutoCalibration
            self.includeSegmentFileSizes = includeSegmentFileSizes
            self.includeUnloadedSegments = includeUnloadedSegments
            self.level = level
        }
    }
}

extension ElasticElasticsearchContracts3.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var completionFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var fielddataFields: Elastic.Elasticsearch.FieldsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var forbidClosedIndices: Bool?
        public var groups: ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery.Groups?
        public var includeAutoCalibration: Bool?
        public var includeSegmentFileSizes: Bool?
        public var includeUnloadedSegments: Bool?
        public var level: ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery.Level?

        public init(
            completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            forbidClosedIndices: Bool? = nil,
            groups: ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery.Groups? = nil,
            includeAutoCalibration: Bool? = nil,
            includeSegmentFileSizes: Bool? = nil,
            includeUnloadedSegments: Bool? = nil,
            level: ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery.Level? = nil
        ) {
            self.completionFields = completionFields
            self.expandWildcards = expandWildcards
            self.fielddataFields = fielddataFields
            self.fields = fields
            self.forbidClosedIndices = forbidClosedIndices
            self.groups = groups
            self.includeAutoCalibration = includeAutoCalibration
            self.includeSegmentFileSizes = includeSegmentFileSizes
            self.includeUnloadedSegments = includeUnloadedSegments
            self.level = level
        }
    }
}

extension ElasticElasticsearchContracts3.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexMetricQuery: Hashable, Sendable, Form.Coded {
        public var completionFields: Elastic.Elasticsearch.FieldsForm?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var fielddataFields: Elastic.Elasticsearch.FieldsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var forbidClosedIndices: Bool?
        public var groups: ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery.Groups?
        public var includeAutoCalibration: Bool?
        public var includeSegmentFileSizes: Bool?
        public var includeUnloadedSegments: Bool?
        public var level: ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery.Level?

        public init(
            completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            forbidClosedIndices: Bool? = nil,
            groups: ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery.Groups? = nil,
            includeAutoCalibration: Bool? = nil,
            includeSegmentFileSizes: Bool? = nil,
            includeUnloadedSegments: Bool? = nil,
            level: ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery.Level? = nil
        ) {
            self.completionFields = completionFields
            self.expandWildcards = expandWildcards
            self.fielddataFields = fielddataFields
            self.fields = fields
            self.forbidClosedIndices = forbidClosedIndices
            self.groups = groups
            self.includeAutoCalibration = includeAutoCalibration
            self.includeSegmentFileSizes = includeSegmentFileSizes
            self.includeUnloadedSegments = includeUnloadedSegments
            self.level = level
        }
    }
}

extension ElasticElasticsearchContracts3.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        @Named("_all")
        public var all: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsIndicesStats>
        public var indices: [String: Elastic.Elasticsearch.IndicesStatsIndicesStats]?

        public init(
            shards: Elastic.Elasticsearch.ShardStatistics,
            all: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsIndicesStats>,
            indices: [String: Elastic.Elasticsearch.IndicesStatsIndicesStats]? = nil
        ) {
            self.shards = shards
            self.all = all
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts3.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMetric: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        @Named("_all")
        public var all: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsIndicesStats>
        public var indices: [String: Elastic.Elasticsearch.IndicesStatsIndicesStats]?

        public init(
            shards: Elastic.Elasticsearch.ShardStatistics,
            all: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsIndicesStats>,
            indices: [String: Elastic.Elasticsearch.IndicesStatsIndicesStats]? = nil
        ) {
            self.shards = shards
            self.all = all
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts3.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndexQuery: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        @Named("_all")
        public var all: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsIndicesStats>
        public var indices: [String: Elastic.Elasticsearch.IndicesStatsIndicesStats]?

        public init(
            shards: Elastic.Elasticsearch.ShardStatistics,
            all: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsIndicesStats>,
            indices: [String: Elastic.Elasticsearch.IndicesStatsIndicesStats]? = nil
        ) {
            self.shards = shards
            self.all = all
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts3.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndexMetric: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        @Named("_all")
        public var all: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsIndicesStats>
        public var indices: [String: Elastic.Elasticsearch.IndicesStatsIndicesStats]?

        public init(
            shards: Elastic.Elasticsearch.ShardStatistics,
            all: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.IndicesStatsIndicesStats>,
            indices: [String: Elastic.Elasticsearch.IndicesStatsIndicesStats]? = nil
        ) {
            self.shards = shards
            self.all = all
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetQuery.Groups {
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

extension ElasticElasticsearchContracts3.Stats.Request.GetQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetQuery {
    public indirect enum Groups: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cluster
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery.Groups {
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

extension ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery {
    public indirect enum Groups: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cluster
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery.Groups {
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

extension ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery {
    public indirect enum Groups: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cluster
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery.Groups {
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

extension ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery {
    public indirect enum Groups: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cluster
        case indices
        case shards
    }
}
