public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum GeoBounds: Hashable, Sendable, JSON.Coded {
        indirect case coordsGeoBounds(Elastic.Elasticsearch.CoordsGeoBounds)
        indirect case topLeftBottomRightGeoBounds(Elastic.Elasticsearch.TopLeftBottomRightGeoBounds)
        indirect case topRightBottomLeftGeoBounds(Elastic.Elasticsearch.TopRightBottomLeftGeoBounds)
        indirect case wktGeoBounds(Elastic.Elasticsearch.WktGeoBounds)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.GeoBounds {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["top", "bottom", "left", "right"]) { return .coordsGeoBounds(try Elastic.Elasticsearch.CoordsGeoBounds.coder.parse(json: json)) }
                if json.isObject && Elastic.Elasticsearch.has(json, ["top_left", "bottom_right"]) {
                    return .topLeftBottomRightGeoBounds(try Elastic.Elasticsearch.TopLeftBottomRightGeoBounds.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["top_right", "bottom_left"]) {
                    return .topRightBottomLeftGeoBounds(try Elastic.Elasticsearch.TopRightBottomLeftGeoBounds.coder.parse(json: json))
                }
                if json.isObject && Elastic.Elasticsearch.has(json, ["wkt"]) { return .wktGeoBounds(try Elastic.Elasticsearch.WktGeoBounds.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .coordsGeoBounds(let value): try Elastic.Elasticsearch.CoordsGeoBounds.coder.json(value)
                case .topLeftBottomRightGeoBounds(let value): try Elastic.Elasticsearch.TopLeftBottomRightGeoBounds.coder.json(value)
                case .topRightBottomLeftGeoBounds(let value): try Elastic.Elasticsearch.TopRightBottomLeftGeoBounds.coder.json(value)
                case .wktGeoBounds(let value): try Elastic.Elasticsearch.WktGeoBounds.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
