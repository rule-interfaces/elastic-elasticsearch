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
    public struct Fielddata: Fielddata.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatFielddataFielddataRecord]
            func list(
                fields: String,
                _ query: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatFielddataFielddataRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Fielddata: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Fielddata.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/fielddata"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Fielddata.ListFields: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/fielddata"
        \.fields
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Fielddata {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.Fielddata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var h: Elastic.Elasticsearch.CatTypesCatFieldDataColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery.Time?

        public init(
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            h: Elastic.Elasticsearch.CatTypesCatFieldDataColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery.Time? = nil
        ) {
            self.fields = fields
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

extension ElasticElasticsearchContracts1.Cat.Fielddata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListFieldsQuery: Hashable, Sendable, Form.Coded {
        public var fields: Elastic.Elasticsearch.FieldsForm?
        public var h: Elastic.Elasticsearch.CatTypesCatFieldDataColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery.Time?

        public init(
            fields: Elastic.Elasticsearch.FieldsForm? = nil,
            h: Elastic.Elasticsearch.CatTypesCatFieldDataColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery.Time? = nil
        ) {
            self.fields = fields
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

extension ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery {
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

extension ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery {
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
