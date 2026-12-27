public import Byte
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mvt: Mvt.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                field: String,
                zoom: Int64,
                x: Int64,
                y: Int64,
                _ query: ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts6.Mvt.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> [Byte]
            func callAsFunction(
                index: String,
                field: String,
                zoom: Int64,
                x: Int64,
                y: Int64,
                _ query: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> [Byte]
        }
    }
}

extension ElasticElasticsearchContracts6.Mvt: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Mvt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_prometheus/{}/api/v1/status/buildinfo")
        \.index
        "_mvt"
        \.field
        \.zoom
        \.x
        \.y
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.mapbox-vector-tile"))
        HTTP.Query.form(ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Mvt.RequestValues.Get.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Elastic.Elasticsearch.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.mapbox-vector-tile"), or: Elastic.Elasticsearch.Failure.refusal)
    }
}

extension ElasticElasticsearchContracts6.Mvt.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        \.index
        "_mvt"
        \.field
        \.zoom
        \.x
        \.y
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.mapbox-vector-tile"))
        HTTP.Query.form(ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Elastic.Elasticsearch.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "vnd.mapbox-vector-tile"), or: Elastic.Elasticsearch.Failure.refusal)
    }
}

extension ElasticElasticsearchContracts6.Mvt {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var exactBounds: Bool?
        public var extent: Int64?
        public var gridAgg: ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery.GridAgg?
        public var gridPrecision: Int64?
        public var gridType: ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery.GridType?
        public var size: Int64?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHitsForm?
        public var withLabels: Bool?

        public init(
            exactBounds: Bool? = nil,
            extent: Int64? = nil,
            gridAgg: ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery.GridAgg? = nil,
            gridPrecision: Int64? = nil,
            gridType: ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery.GridType? = nil,
            size: Int64? = nil,
            trackTotalHits: Elastic.Elasticsearch.SearchTrackHitsForm? = nil,
            withLabels: Bool? = nil
        ) {
            self.exactBounds = exactBounds
            self.extent = extent
            self.gridAgg = gridAgg
            self.gridPrecision = gridPrecision
            self.gridType = gridType
            self.size = size
            self.trackTotalHits = trackTotalHits
            self.withLabels = withLabels
        }
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var aggs: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var buffer: Int64?
        public var exactBounds: Bool?
        public var extent: Int64?
        public var fields: Elastic.Elasticsearch.Fields?
        public var gridAgg: ElasticElasticsearchContracts6.Mvt.RequestValues.Get.GridAgg?
        public var gridPrecision: Int64?
        public var gridType: ElasticElasticsearchContracts6.Mvt.RequestValues.Get.GridType?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var size: Int64?
        public var sort: Elastic.Elasticsearch.Sort?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?
        public var withLabels: Bool?

        public init(
            aggs: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            buffer: Int64? = nil,
            exactBounds: Bool? = nil,
            extent: Int64? = nil,
            fields: Elastic.Elasticsearch.Fields? = nil,
            gridAgg: ElasticElasticsearchContracts6.Mvt.RequestValues.Get.GridAgg? = nil,
            gridPrecision: Int64? = nil,
            gridType: ElasticElasticsearchContracts6.Mvt.RequestValues.Get.GridType? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            size: Int64? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            trackTotalHits: Elastic.Elasticsearch.SearchTrackHits? = nil,
            withLabels: Bool? = nil
        ) {
            self.aggs = aggs
            self.buffer = buffer
            self.exactBounds = exactBounds
            self.extent = extent
            self.fields = fields
            self.gridAgg = gridAgg
            self.gridPrecision = gridPrecision
            self.gridType = gridType
            self.query = query
            self.runtimeMappings = runtimeMappings
            self.size = size
            self.sort = sort
            self.trackTotalHits = trackTotalHits
            self.withLabels = withLabels
        }
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var exactBounds: Bool?
        public var extent: Int64?
        public var gridAgg: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery.GridAgg?
        public var gridPrecision: Int64?
        public var gridType: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery.GridType?
        public var size: Int64?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHitsForm?
        public var withLabels: Bool?

        public init(
            exactBounds: Bool? = nil,
            extent: Int64? = nil,
            gridAgg: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery.GridAgg? = nil,
            gridPrecision: Int64? = nil,
            gridType: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery.GridType? = nil,
            size: Int64? = nil,
            trackTotalHits: Elastic.Elasticsearch.SearchTrackHitsForm? = nil,
            withLabels: Bool? = nil
        ) {
            self.exactBounds = exactBounds
            self.extent = extent
            self.gridAgg = gridAgg
            self.gridPrecision = gridPrecision
            self.gridType = gridType
            self.size = size
            self.trackTotalHits = trackTotalHits
            self.withLabels = withLabels
        }
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var aggs: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var buffer: Int64?
        public var exactBounds: Bool?
        public var extent: Int64?
        public var fields: Elastic.Elasticsearch.Fields?
        public var gridAgg: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction.GridAgg?
        public var gridPrecision: Int64?
        public var gridType: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction.GridType?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var size: Int64?
        public var sort: Elastic.Elasticsearch.Sort?
        public var trackTotalHits: Elastic.Elasticsearch.SearchTrackHits?
        public var withLabels: Bool?

        public init(
            aggs: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            buffer: Int64? = nil,
            exactBounds: Bool? = nil,
            extent: Int64? = nil,
            fields: Elastic.Elasticsearch.Fields? = nil,
            gridAgg: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction.GridAgg? = nil,
            gridPrecision: Int64? = nil,
            gridType: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction.GridType? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            size: Int64? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            trackTotalHits: Elastic.Elasticsearch.SearchTrackHits? = nil,
            withLabels: Bool? = nil
        ) {
            self.aggs = aggs
            self.buffer = buffer
            self.exactBounds = exactBounds
            self.extent = extent
            self.fields = fields
            self.gridAgg = gridAgg
            self.gridPrecision = gridPrecision
            self.gridType = gridType
            self.query = query
            self.runtimeMappings = runtimeMappings
            self.size = size
            self.sort = sort
            self.trackTotalHits = trackTotalHits
            self.withLabels = withLabels
        }
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery.GridAgg {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery.GridType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery {
    public enum GridAgg: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case geotile
        case geohex
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery {
    public enum GridType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case grid
        case point
        case centroid
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.Get.GridAgg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "geotile": .geotile
            case "geohex": .geohex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .geotile: "geotile"
        case .geohex: "geohex"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.Get.GridType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "grid": .grid
            case "point": .point
            case "centroid": .centroid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .grid: "grid"
        case .point: "point"
        case .centroid: "centroid"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.Get {
    public enum GridAgg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case geotile
        case geohex
        case other(String)
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.Get {
    public enum GridType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case grid
        case point
        case centroid
        case other(String)
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery.GridAgg {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery.GridType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery {
    public enum GridAgg: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case geotile
        case geohex
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery {
    public enum GridType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case grid
        case point
        case centroid
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction.GridAgg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "geotile": .geotile
            case "geohex": .geohex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .geotile: "geotile"
        case .geohex: "geohex"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction.GridType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "grid": .grid
            case "point": .point
            case "centroid": .centroid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .grid: "grid"
        case .point: "point"
        case .centroid: "centroid"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction {
    public enum GridAgg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case geotile
        case geohex
        case other(String)
    }
}

extension ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction {
    public enum GridType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case grid
        case point
        case centroid
        case other(String)
    }
}
