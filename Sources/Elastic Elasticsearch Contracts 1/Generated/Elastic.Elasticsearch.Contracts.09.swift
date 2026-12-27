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
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCountCountRecord]
            func callAsFunction(
                _ query: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery,
                _ request: JSON
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCountCountRecord]
            func list(
                index: String,
                _ query: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCountCountRecord]
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery,
                _ request: JSON
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCountCountRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Count: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Count.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/count"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Count.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_cat/count"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Count.ListIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/count"
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Count.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_cat/count"
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Count {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var h: Elastic.Elasticsearch.CatTypesCatCountColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery.Time?

        public init(
            h: Elastic.Elasticsearch.CatTypesCatCountColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery.Time? = nil
        ) {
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

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var h: Elastic.Elasticsearch.CatTypesCatCountColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery.Time?

        public init(
            h: Elastic.Elasticsearch.CatTypesCatCountColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery.Time? = nil
        ) {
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

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIndexQuery: Hashable, Sendable, Form.Coded {
        public var h: Elastic.Elasticsearch.CatTypesCatCountColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery.Time?

        public init(
            h: Elastic.Elasticsearch.CatTypesCatCountColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery.Time? = nil
        ) {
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

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var h: Elastic.Elasticsearch.CatTypesCatCountColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery.Time?

        public init(
            h: Elastic.Elasticsearch.CatTypesCatCountColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery.Time? = nil
        ) {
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

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery {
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

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery {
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

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery {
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

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery {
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
