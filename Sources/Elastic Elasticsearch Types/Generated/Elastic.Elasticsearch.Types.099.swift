public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingDenseVectorProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingDenseVectorProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingDenseVectorProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingDenseVectorProperty.SyntheticSourceKeep?
        public var dims: Int64?
        public var elementType: Elastic.Elasticsearch.MappingDenseVectorProperty.ElementType?
        public var index: Bool?
        public var indexOptions: Elastic.Elasticsearch.MappingDenseVectorIndexOptions?
        public var similarity: Elastic.Elasticsearch.MappingDenseVectorProperty.Similarity?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingDenseVectorProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingDenseVectorProperty.SyntheticSourceKeep? = nil,
            dims: Int64? = nil,
            elementType: Elastic.Elasticsearch.MappingDenseVectorProperty.ElementType? = nil,
            index: Bool? = nil,
            indexOptions: Elastic.Elasticsearch.MappingDenseVectorIndexOptions? = nil,
            similarity: Elastic.Elasticsearch.MappingDenseVectorProperty.Similarity? = nil
        ) {
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.dims = dims
            self.elementType = elementType
            self.index = index
            self.indexOptions = indexOptions
            self.similarity = similarity
            self.type = .denseVector
        }

        private init(
            type: Elastic.Elasticsearch.MappingDenseVectorProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingDenseVectorProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingDenseVectorProperty.SyntheticSourceKeep?,
            dims: Int64?,
            elementType: Elastic.Elasticsearch.MappingDenseVectorProperty.ElementType?,
            index: Bool?,
            indexOptions: Elastic.Elasticsearch.MappingDenseVectorIndexOptions?,
            similarity: Elastic.Elasticsearch.MappingDenseVectorProperty.Similarity?
        ) {
            self.type = type
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.dims = dims
            self.elementType = elementType
            self.index = index
            self.indexOptions = indexOptions
            self.similarity = similarity
        }
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorProperty.Dynamic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "runtime": .runtime
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .runtime: "runtime"
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorProperty.SyntheticSourceKeep {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "arrays": .arrays
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .arrays: "arrays"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingDenseVectorProperty.ElementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bit": .bit
            case "byte": .byte
            case "float": .float
            case "bfloat16": .bfloat16
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bit: "bit"
        case .byte: "byte"
        case .float: "float"
        case .bfloat16: "bfloat16"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorProperty.Similarity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cosine": .cosine
            case "dot_product": .dotProduct
            case "l2_norm": .l2Norm
            case "max_inner_product": .maxInnerProduct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cosine: "cosine"
        case .dotProduct: "dot_product"
        case .l2Norm: "l2_norm"
        case .maxInnerProduct: "max_inner_product"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case denseVector = "dense_vector"
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorProperty {
    public enum ElementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bit
        case byte
        case float
        case bfloat16
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingDenseVectorProperty {
    public enum Similarity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case dotProduct
        case l2Norm
        case maxInnerProduct
        case other(String)
    }
}
