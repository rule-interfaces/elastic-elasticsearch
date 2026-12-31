public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts6.Nodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesStatsResponseBase
            func get(
                nodeId: String,
                _ query: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesStatsResponseBase
            func get(
                metric: String,
                _ query: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesStatsResponseBase
            func get(
                nodeId: String,
                metric: String,
                _ query: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesStatsResponseBase
            func get(
                metric: String,
                indexMetric: String,
                _ query: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricIndexMetricQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesStatsResponseBase
            func get(
                nodeId: String,
                metric: String,
                indexMetric: String,
                _ query: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricIndexMetricQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesStatsResponseBase
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Nodes.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_nodes/stats"
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.GetNodeIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_nodes/stats/{}", "_nodes/usage/{}")
        "_nodes"
        \.nodeId
        "stats"
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.GetMetricQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_nodes/stats"
        \.metric
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.GetNodeIdMetricQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_nodes/stats/{}/{}")
        "_nodes"
        \.nodeId
        "stats"
        \.metric
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.GetMetricIndexMetric: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_nodes/stats"
        \.metric
        \.indexMetric
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricIndexMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.GetNodeIdMetricIndexMetric: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_nodes"
        \.nodeId
        "stats"
        \.metric
        \.indexMetric
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricIndexMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var completionFields: Elastic.Elasticsearch.FieldsForm?
        public var fielddataFields: Elastic.Elasticsearch.FieldsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var groups: Bool?
        public var includeSegmentFileSizes: Bool?
        public var level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetQuery.Level?
        public var timeout: String?
        public var types: [String]?
        public var includeUnloadedSegments: Bool?

        public init(
            completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            groups: Bool? = nil,
            includeSegmentFileSizes: Bool? = nil,
            level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetQuery.Level? = nil,
            timeout: String? = nil,
            types: [String]? = nil,
            includeUnloadedSegments: Bool? = nil
        ) {
            self.completionFields = completionFields
            self.fielddataFields = fielddataFields
            self.fields = fields
            self.groups = groups
            self.includeSegmentFileSizes = includeSegmentFileSizes
            self.level = level
            self.timeout = timeout
            self.types = types
            self.includeUnloadedSegments = includeUnloadedSegments
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNodeIdQuery: Hashable, Sendable, Form.Coded {
        public var completionFields: Elastic.Elasticsearch.FieldsForm?
        public var fielddataFields: Elastic.Elasticsearch.FieldsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var groups: Bool?
        public var includeSegmentFileSizes: Bool?
        public var level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdQuery.Level?
        public var timeout: String?
        public var types: [String]?
        public var includeUnloadedSegments: Bool?

        public init(
            completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            groups: Bool? = nil,
            includeSegmentFileSizes: Bool? = nil,
            level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdQuery.Level? = nil,
            timeout: String? = nil,
            types: [String]? = nil,
            includeUnloadedSegments: Bool? = nil
        ) {
            self.completionFields = completionFields
            self.fielddataFields = fielddataFields
            self.fields = fields
            self.groups = groups
            self.includeSegmentFileSizes = includeSegmentFileSizes
            self.level = level
            self.timeout = timeout
            self.types = types
            self.includeUnloadedSegments = includeUnloadedSegments
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMetricQuery: Hashable, Sendable, Form.Coded {
        public var completionFields: Elastic.Elasticsearch.FieldsForm?
        public var fielddataFields: Elastic.Elasticsearch.FieldsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var groups: Bool?
        public var includeSegmentFileSizes: Bool?
        public var level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricQuery.Level?
        public var timeout: String?
        public var types: [String]?
        public var includeUnloadedSegments: Bool?

        public init(
            completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            groups: Bool? = nil,
            includeSegmentFileSizes: Bool? = nil,
            level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricQuery.Level? = nil,
            timeout: String? = nil,
            types: [String]? = nil,
            includeUnloadedSegments: Bool? = nil
        ) {
            self.completionFields = completionFields
            self.fielddataFields = fielddataFields
            self.fields = fields
            self.groups = groups
            self.includeSegmentFileSizes = includeSegmentFileSizes
            self.level = level
            self.timeout = timeout
            self.types = types
            self.includeUnloadedSegments = includeUnloadedSegments
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNodeIdMetricQuery: Hashable, Sendable, Form.Coded {
        public var completionFields: Elastic.Elasticsearch.FieldsForm?
        public var fielddataFields: Elastic.Elasticsearch.FieldsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var groups: Bool?
        public var includeSegmentFileSizes: Bool?
        public var level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricQuery.Level?
        public var timeout: String?
        public var types: [String]?
        public var includeUnloadedSegments: Bool?

        public init(
            completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            groups: Bool? = nil,
            includeSegmentFileSizes: Bool? = nil,
            level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricQuery.Level? = nil,
            timeout: String? = nil,
            types: [String]? = nil,
            includeUnloadedSegments: Bool? = nil
        ) {
            self.completionFields = completionFields
            self.fielddataFields = fielddataFields
            self.fields = fields
            self.groups = groups
            self.includeSegmentFileSizes = includeSegmentFileSizes
            self.level = level
            self.timeout = timeout
            self.types = types
            self.includeUnloadedSegments = includeUnloadedSegments
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMetricIndexMetricQuery: Hashable, Sendable, Form.Coded {
        public var completionFields: Elastic.Elasticsearch.FieldsForm?
        public var fielddataFields: Elastic.Elasticsearch.FieldsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var groups: Bool?
        public var includeSegmentFileSizes: Bool?
        public var level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricIndexMetricQuery.Level?
        public var timeout: String?
        public var types: [String]?
        public var includeUnloadedSegments: Bool?

        public init(
            completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            groups: Bool? = nil,
            includeSegmentFileSizes: Bool? = nil,
            level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricIndexMetricQuery.Level? = nil,
            timeout: String? = nil,
            types: [String]? = nil,
            includeUnloadedSegments: Bool? = nil
        ) {
            self.completionFields = completionFields
            self.fielddataFields = fielddataFields
            self.fields = fields
            self.groups = groups
            self.includeSegmentFileSizes = includeSegmentFileSizes
            self.level = level
            self.timeout = timeout
            self.types = types
            self.includeUnloadedSegments = includeUnloadedSegments
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNodeIdMetricIndexMetricQuery: Hashable, Sendable, Form.Coded {
        public var completionFields: Elastic.Elasticsearch.FieldsForm?
        public var fielddataFields: Elastic.Elasticsearch.FieldsForm?
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var groups: Bool?
        public var includeSegmentFileSizes: Bool?
        public var level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricIndexMetricQuery.Level?
        public var timeout: String?
        public var types: [String]?
        public var includeUnloadedSegments: Bool?

        public init(
            completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            groups: Bool? = nil,
            includeSegmentFileSizes: Bool? = nil,
            level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricIndexMetricQuery.Level? = nil,
            timeout: String? = nil,
            types: [String]? = nil,
            includeUnloadedSegments: Bool? = nil
        ) {
            self.completionFields = completionFields
            self.fielddataFields = fielddataFields
            self.fields = fields
            self.groups = groups
            self.includeSegmentFileSizes = includeSegmentFileSizes
            self.level = level
            self.timeout = timeout
            self.types = types
            self.includeUnloadedSegments = includeUnloadedSegments
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case node
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case node
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case node
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case node
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricIndexMetricQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetMetricIndexMetricQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case node
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricIndexMetricQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricIndexMetricQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case node
        case indices
        case shards
    }
}
