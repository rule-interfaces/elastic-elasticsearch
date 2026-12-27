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
    public struct Recovery: Recovery.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatRecoveryRecoveryRecord]
            func list(
                index: String,
                _ query: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatRecoveryRecoveryRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Recovery: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Recovery.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/recovery"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Recovery.ListIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/recovery"
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Recovery {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.Recovery.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var activeOnly: Bool?
        public var detailed: Bool?
        public var index: Elastic.Elasticsearch.IndicesForm?
        public var h: Elastic.Elasticsearch.CatTypesCatRecoveryColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery.Time?

        public init(
            activeOnly: Bool? = nil,
            detailed: Bool? = nil,
            index: Elastic.Elasticsearch.IndicesForm? = nil,
            h: Elastic.Elasticsearch.CatTypesCatRecoveryColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery.Time? = nil
        ) {
            self.activeOnly = activeOnly
            self.detailed = detailed
            self.index = index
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

extension ElasticElasticsearchContracts1.Cat.Recovery.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIndexQuery: Hashable, Sendable, Form.Coded {
        public var activeOnly: Bool?
        public var detailed: Bool?
        public var index: Elastic.Elasticsearch.IndicesForm?
        public var h: Elastic.Elasticsearch.CatTypesCatRecoveryColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery.Time?

        public init(
            activeOnly: Bool? = nil,
            detailed: Bool? = nil,
            index: Elastic.Elasticsearch.IndicesForm? = nil,
            h: Elastic.Elasticsearch.CatTypesCatRecoveryColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery.Time? = nil
        ) {
            self.activeOnly = activeOnly
            self.detailed = detailed
            self.index = index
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

extension ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery {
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

extension ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery {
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
