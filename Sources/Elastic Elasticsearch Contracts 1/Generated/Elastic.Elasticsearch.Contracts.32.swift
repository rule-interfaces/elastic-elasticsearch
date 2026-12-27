public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
    public struct Transforms: Transforms.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatTransformsTransformsRecord]
            func list(
                transformId: String,
                _ query: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatTransformsTransformsRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Transforms: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Transforms.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/transforms"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Transforms.ListTransformId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/transforms"
        \.transformId
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Transforms {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.Transforms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var from: Int64?
        public var h: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm?
        public var s: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm?
        public var size: Int64?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery.Time?

        public init(
            allowNoMatch: Bool? = nil,
            from: Int64? = nil,
            h: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm? = nil,
            s: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm? = nil,
            size: Int64? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery.Time? = nil
        ) {
            self.allowNoMatch = allowNoMatch
            self.from = from
            self.h = h
            self.s = s
            self.size = size
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Transforms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListTransformIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var from: Int64?
        public var h: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm?
        public var s: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm?
        public var size: Int64?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery.Time?

        public init(
            allowNoMatch: Bool? = nil,
            from: Int64? = nil,
            h: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm? = nil,
            s: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm? = nil,
            size: Int64? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery.Time? = nil
        ) {
            self.allowNoMatch = allowNoMatch
            self.from = from
            self.h = h
            self.s = s
            self.size = size
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery {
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

extension ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery {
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
