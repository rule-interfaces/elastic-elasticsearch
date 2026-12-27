public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoHashLocation: Hashable, Sendable, JSON.Coded {
        public var geohash: String

        public init(geohash: String) {
            self.geohash = geohash
        }
    }
}
