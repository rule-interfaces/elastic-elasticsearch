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

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlDataFrameAnalyticsDataFrameAnalyticsRecord]
            func list(
                id: String,
                _ query: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatMlDataFrameAnalyticsDataFrameAnalyticsRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/ml/data_frame/analytics"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.ListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/ml/data_frame/analytics"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var h: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm?
        public var s: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery.Time?

        public init(
            allowNoMatch: Bool? = nil,
            h: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm? = nil,
            s: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery.Time? = nil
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

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var h: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm?
        public var s: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery.Time?

        public init(
            allowNoMatch: Bool? = nil,
            h: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm? = nil,
            s: Elastic.Elasticsearch.CatTypesCatDfaColumnsForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery.Time? = nil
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

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListQuery {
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

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Ml.DataFrame.Analytics.Request.ListIdQuery {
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
