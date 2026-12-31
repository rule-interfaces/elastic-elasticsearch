public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoLine: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var coordinates: [[Double]]

        public init(type: String, coordinates: [[Double]]) {
            self.type = type
            self.coordinates = coordinates
        }
    }
}
