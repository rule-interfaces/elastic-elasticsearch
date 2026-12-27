public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts1.Cat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatSegmentsSegmentsRecord]
            func list(
                index: String,
                _ query: ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatSegmentsSegmentsRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Segments: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Segments.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/segments"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Segments.ListIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/segments"
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Segments {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var h: Elastic.Elasticsearch.CatTypesCatSegmentsColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var local: Bool?
        public var masterTimeout: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var allowNoIndices: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var allowClosed: Bool?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery.Time?

        public init(
            h: Elastic.Elasticsearch.CatTypesCatSegmentsColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            allowNoIndices: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            allowClosed: Bool? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery.Time? = nil
        ) {
            self.h = h
            self.s = s
            self.local = local
            self.masterTimeout = masterTimeout
            self.expandWildcards = expandWildcards
            self.allowNoIndices = allowNoIndices
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.allowClosed = allowClosed
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIndexQuery: Hashable, Sendable, Form.Coded {
        public var h: Elastic.Elasticsearch.CatTypesCatSegmentsColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var local: Bool?
        public var masterTimeout: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var allowNoIndices: Bool?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var allowClosed: Bool?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery.Time?

        public init(
            h: Elastic.Elasticsearch.CatTypesCatSegmentsColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            allowNoIndices: Bool? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            allowClosed: Bool? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery.Time? = nil
        ) {
            self.h = h
            self.s = s
            self.local = local
            self.masterTimeout = masterTimeout
            self.expandWildcards = expandWildcards
            self.allowNoIndices = allowNoIndices
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.allowClosed = allowClosed
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Segments.Request.ListQuery {
    public enum Time: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nanos
        case micros
        case ms
        case s
        case m
        case h
        case d
    }
}

extension ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Segments.Request.ListIndexQuery {
    public enum Time: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nanos
        case micros
        case ms
        case s
        case m
        case h
        case d
    }
}
