public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorConnectorConfigProperties: Hashable, Sendable, JSON.Coded {
        public var defaultValue: Elastic.Elasticsearch.ScalarValue
        public var dependsOn: [Elastic.Elasticsearch.ConnectorDependency]
        public var display: Elastic.Elasticsearch.ConnectorConnectorConfigProperties.Display
        public var label: String
        public var options: [Elastic.Elasticsearch.ConnectorSelectOption]
        public var required: Bool
        public var sensitive: Bool
        public var value: JSON
        public var category: String?
        public var order: Int64?
        public var placeholder: String?
        public var tooltip: Elastic.Elasticsearch.ConnectorConnectorConfigProperties.Tooltip?
        public var type: Elastic.Elasticsearch.ConnectorConnectorConfigProperties.TypeValue?
        public var uiRestrictions: [String]?
        public var validations: [Elastic.Elasticsearch.ConnectorValidation]?

        public init(
            defaultValue: Elastic.Elasticsearch.ScalarValue,
            dependsOn: [Elastic.Elasticsearch.ConnectorDependency],
            display: Elastic.Elasticsearch.ConnectorConnectorConfigProperties.Display,
            label: String,
            options: [Elastic.Elasticsearch.ConnectorSelectOption],
            required: Bool,
            sensitive: Bool,
            value: JSON,
            category: String? = nil,
            order: Int64? = nil,
            placeholder: String? = nil,
            tooltip: Elastic.Elasticsearch.ConnectorConnectorConfigProperties.Tooltip? = nil,
            type: Elastic.Elasticsearch.ConnectorConnectorConfigProperties.TypeValue? = nil,
            uiRestrictions: [String]? = nil,
            validations: [Elastic.Elasticsearch.ConnectorValidation]? = nil
        ) {
            self.defaultValue = defaultValue
            self.dependsOn = dependsOn
            self.display = display
            self.label = label
            self.options = options
            self.required = required
            self.sensitive = sensitive
            self.value = value
            self.category = category
            self.order = order
            self.placeholder = placeholder
            self.tooltip = tooltip
            self.type = type
            self.uiRestrictions = uiRestrictions
            self.validations = validations
        }
    }
}

extension Elastic.Elasticsearch.ConnectorConnectorConfigProperties.Display {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "textbox": .textbox
            case "textarea": .textarea
            case "numeric": .numeric
            case "toggle": .toggle
            case "dropdown": .dropdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textbox: "textbox"
        case .textarea: "textarea"
        case .numeric: "numeric"
        case .toggle: "toggle"
        case .dropdown: "dropdown"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ConnectorConnectorConfigProperties.Tooltip {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.ConnectorConnectorConfigProperties.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "str": .str
            case "int": .int
            case "list": .list
            case "bool": .bool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .str: "str"
        case .int: "int"
        case .list: "list"
        case .bool: "bool"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ConnectorConnectorConfigProperties {
    public enum Display: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textbox
        case textarea
        case numeric
        case toggle
        case dropdown
        case other(String)
    }
}

extension Elastic.Elasticsearch.ConnectorConnectorConfigProperties {
    public enum Tooltip: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ConnectorConnectorConfigProperties {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case str
        case int
        case list
        case bool
        case other(String)
    }
}
