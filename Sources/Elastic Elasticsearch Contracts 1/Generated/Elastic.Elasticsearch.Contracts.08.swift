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
    public struct ComponentTemplates: ComponentTemplates.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatComponentTemplatesComponentTemplate]
            func list(
                name: String,
                _ query: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatComponentTemplatesComponentTemplate]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/component_templates"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.ListName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/component_templates"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListNameQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var h: Elastic.Elasticsearch.CatTypesCatComponentColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var local: Bool?
        public var masterTimeout: String?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery.Time?

        public init(
            h: Elastic.Elasticsearch.CatTypesCatComponentColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery.Time? = nil
        ) {
            self.h = h
            self.s = s
            self.local = local
            self.masterTimeout = masterTimeout
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListNameQuery: Hashable, Sendable, Form.Coded {
        public var h: Elastic.Elasticsearch.CatTypesCatComponentColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var local: Bool?
        public var masterTimeout: String?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListNameQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListNameQuery.Time?

        public init(
            h: Elastic.Elasticsearch.CatTypesCatComponentColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListNameQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListNameQuery.Time? = nil
        ) {
            self.h = h
            self.s = s
            self.local = local
            self.masterTimeout = masterTimeout
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListQuery {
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

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListNameQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListNameQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListNameQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.ComponentTemplates.Request.ListNameQuery {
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
