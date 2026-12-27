public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum GeoLocation: Hashable, Sendable, JSON.Coded {
        indirect case latLonGeoLocation(Elastic.Elasticsearch.LatLonGeoLocation)
        indirect case geoHashLocation(Elastic.Elasticsearch.GeoHashLocation)
        indirect case list([Double])
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.GeoLocation {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["lat", "lon"]) { return .latLonGeoLocation(try Elastic.Elasticsearch.LatLonGeoLocation.coder.parse(json: json)) }
                if json.isObject && Elastic.Elasticsearch.has(json, ["geohash"]) { return .geoHashLocation(try Elastic.Elasticsearch.GeoHashLocation.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .latLonGeoLocation(let value): try Elastic.Elasticsearch.LatLonGeoLocation.coder.json(value)
                case .geoHashLocation(let value): try Elastic.Elasticsearch.GeoHashLocation.coder.json(value)
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
