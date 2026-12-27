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
    public struct Indices: Indices.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatIndicesIndicesRecord]
            func list(
                index: String,
                _ query: ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatIndicesIndicesRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Indices: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Indices.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/indices"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Indices.ListIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/indices"
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Indices {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var health: ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Health?
        public var includeUnloadedSegments: Bool?
        public var pri: Bool?
        public var masterTimeout: String?
        public var h: Elastic.Elasticsearch.CatTypesCatIndicesColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Time?

        public init(
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            health: ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Health? = nil,
            includeUnloadedSegments: Bool? = nil,
            pri: Bool? = nil,
            masterTimeout: String? = nil,
            h: Elastic.Elasticsearch.CatTypesCatIndicesColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Time? = nil
        ) {
            self.expandWildcards = expandWildcards
            self.health = health
            self.includeUnloadedSegments = includeUnloadedSegments
            self.pri = pri
            self.masterTimeout = masterTimeout
            self.h = h
            self.s = s
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIndexQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var health: ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Health?
        public var includeUnloadedSegments: Bool?
        public var pri: Bool?
        public var masterTimeout: String?
        public var h: Elastic.Elasticsearch.CatTypesCatIndicesColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Time?

        public init(
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            health: ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Health? = nil,
            includeUnloadedSegments: Bool? = nil,
            pri: Bool? = nil,
            masterTimeout: String? = nil,
            h: Elastic.Elasticsearch.CatTypesCatIndicesColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Time? = nil
        ) {
            self.expandWildcards = expandWildcards
            self.health = health
            self.includeUnloadedSegments = includeUnloadedSegments
            self.pri = pri
            self.masterTimeout = masterTimeout
            self.h = h
            self.s = s
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Health {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery {
    public enum Health: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case green
        case green2 = "GREEN"
        case yellow
        case yellow2 = "YELLOW"
        case red
        case red2 = "RED"
        case unknown
        case unavailable
    }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListQuery {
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

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Health {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery {
    public enum Health: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case green
        case green2 = "GREEN"
        case yellow
        case yellow2 = "YELLOW"
        case red
        case red2 = "RED"
        case unknown
        case unavailable
    }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Indices.Request.ListIndexQuery {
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
