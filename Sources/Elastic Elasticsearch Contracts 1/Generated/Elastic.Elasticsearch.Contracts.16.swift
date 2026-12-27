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

extension ElasticElasticsearchContracts1.Cat.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datafeeds: Datafeeds.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlDatafeedsDatafeedsRecord]
            func list(
                datafeedId: String,
                _ query: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlDatafeedsDatafeedsRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/ml/datafeeds"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.ListDatafeedId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/ml/datafeeds"
        \.datafeedId
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var h: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm?
        public var s: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery.Time?

        public init(
            allowNoMatch: Bool? = nil,
            h: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm? = nil,
            s: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery.Time? = nil
        ) {
            self.allowNoMatch = allowNoMatch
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

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListDatafeedIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var h: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm?
        public var s: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery.Time?

        public init(
            allowNoMatch: Bool? = nil,
            h: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm? = nil,
            s: Elastic.Elasticsearch.CatTypesCatDatafeedColumnsForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery.Time? = nil
        ) {
            self.allowNoMatch = allowNoMatch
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

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListQuery {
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

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.Datafeeds.Request.ListDatafeedIdQuery {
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
