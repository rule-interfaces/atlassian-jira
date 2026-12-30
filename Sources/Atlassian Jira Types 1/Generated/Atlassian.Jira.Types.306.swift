public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraLabelPropertiesInputJackson1: Hashable, Sendable, JSON.Coded {
        public var color: Atlassian.Jira.JiraLabelPropertiesInputJackson1.Color?
        public var name: String?

        public init(color: Atlassian.Jira.JiraLabelPropertiesInputJackson1.Color? = nil, name: String? = nil) {
            self.color = color
            self.name = name
        }
    }
}

extension Atlassian.Jira.JiraLabelPropertiesInputJackson1.Color {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GREY_LIGHTEST": .greyLightest
            case "GREY_LIGHTER": .greyLighter
            case "GREY": .grey
            case "GREY_DARKER": .greyDarker
            case "GREY_DARKEST": .greyDarkest
            case "PURPLE_LIGHTEST": .purpleLightest
            case "PURPLE_LIGHTER": .purpleLighter
            case "PURPLE": .purple
            case "PURPLE_DARKER": .purpleDarker
            case "PURPLE_DARKEST": .purpleDarkest
            case "BLUE_LIGHTEST": .blueLightest
            case "BLUE_LIGHTER": .blueLighter
            case "BLUE": .blue
            case "BLUE_DARKER": .blueDarker
            case "BLUE_DARKEST": .blueDarkest
            case "TEAL_LIGHTEST": .tealLightest
            case "TEAL_LIGHTER": .tealLighter
            case "TEAL": .teal
            case "TEAL_DARKER": .tealDarker
            case "TEAL_DARKEST": .tealDarkest
            case "GREEN_LIGHTEST": .greenLightest
            case "GREEN_LIGHTER": .greenLighter
            case "GREEN": .green
            case "GREEN_DARKER": .greenDarker
            case "GREEN_DARKEST": .greenDarkest
            case "LIME_LIGHTEST": .limeLightest
            case "LIME_LIGHTER": .limeLighter
            case "LIME": .lime
            case "LIME_DARKER": .limeDarker
            case "LIME_DARKEST": .limeDarkest
            case "YELLOW_LIGHTEST": .yellowLightest
            case "YELLOW_LIGHTER": .yellowLighter
            case "YELLOW": .yellow
            case "YELLOW_DARKER": .yellowDarker
            case "YELLOW_DARKEST": .yellowDarkest
            case "ORANGE_LIGHTEST": .orangeLightest
            case "ORANGE_LIGHTER": .orangeLighter
            case "ORANGE": .orange
            case "ORANGE_DARKER": .orangeDarker
            case "ORANGE_DARKEST": .orangeDarkest
            case "RED_LIGHTEST": .redLightest
            case "RED_LIGHTER": .redLighter
            case "RED": .red
            case "RED_DARKER": .redDarker
            case "RED_DARKEST": .redDarkest
            case "MAGENTA_LIGHTEST": .magentaLightest
            case "MAGENTA_LIGHTER": .magentaLighter
            case "MAGENTA": .magenta
            case "MAGENTA_DARKER": .magentaDarker
            case "MAGENTA_DARKEST": .magentaDarkest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .greyLightest: "GREY_LIGHTEST"
        case .greyLighter: "GREY_LIGHTER"
        case .grey: "GREY"
        case .greyDarker: "GREY_DARKER"
        case .greyDarkest: "GREY_DARKEST"
        case .purpleLightest: "PURPLE_LIGHTEST"
        case .purpleLighter: "PURPLE_LIGHTER"
        case .purple: "PURPLE"
        case .purpleDarker: "PURPLE_DARKER"
        case .purpleDarkest: "PURPLE_DARKEST"
        case .blueLightest: "BLUE_LIGHTEST"
        case .blueLighter: "BLUE_LIGHTER"
        case .blue: "BLUE"
        case .blueDarker: "BLUE_DARKER"
        case .blueDarkest: "BLUE_DARKEST"
        case .tealLightest: "TEAL_LIGHTEST"
        case .tealLighter: "TEAL_LIGHTER"
        case .teal: "TEAL"
        case .tealDarker: "TEAL_DARKER"
        case .tealDarkest: "TEAL_DARKEST"
        case .greenLightest: "GREEN_LIGHTEST"
        case .greenLighter: "GREEN_LIGHTER"
        case .green: "GREEN"
        case .greenDarker: "GREEN_DARKER"
        case .greenDarkest: "GREEN_DARKEST"
        case .limeLightest: "LIME_LIGHTEST"
        case .limeLighter: "LIME_LIGHTER"
        case .lime: "LIME"
        case .limeDarker: "LIME_DARKER"
        case .limeDarkest: "LIME_DARKEST"
        case .yellowLightest: "YELLOW_LIGHTEST"
        case .yellowLighter: "YELLOW_LIGHTER"
        case .yellow: "YELLOW"
        case .yellowDarker: "YELLOW_DARKER"
        case .yellowDarkest: "YELLOW_DARKEST"
        case .orangeLightest: "ORANGE_LIGHTEST"
        case .orangeLighter: "ORANGE_LIGHTER"
        case .orange: "ORANGE"
        case .orangeDarker: "ORANGE_DARKER"
        case .orangeDarkest: "ORANGE_DARKEST"
        case .redLightest: "RED_LIGHTEST"
        case .redLighter: "RED_LIGHTER"
        case .red: "RED"
        case .redDarker: "RED_DARKER"
        case .redDarkest: "RED_DARKEST"
        case .magentaLightest: "MAGENTA_LIGHTEST"
        case .magentaLighter: "MAGENTA_LIGHTER"
        case .magenta: "MAGENTA"
        case .magentaDarker: "MAGENTA_DARKER"
        case .magentaDarkest: "MAGENTA_DARKEST"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.JiraLabelPropertiesInputJackson1 {
    public enum Color: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case greyLightest
        case greyLighter
        case grey
        case greyDarker
        case greyDarkest
        case purpleLightest
        case purpleLighter
        case purple
        case purpleDarker
        case purpleDarkest
        case blueLightest
        case blueLighter
        case blue
        case blueDarker
        case blueDarkest
        case tealLightest
        case tealLighter
        case teal
        case tealDarker
        case tealDarkest
        case greenLightest
        case greenLighter
        case green
        case greenDarker
        case greenDarkest
        case limeLightest
        case limeLighter
        case lime
        case limeDarker
        case limeDarkest
        case yellowLightest
        case yellowLighter
        case yellow
        case yellowDarker
        case yellowDarkest
        case orangeLightest
        case orangeLighter
        case orange
        case orangeDarker
        case orangeDarkest
        case redLightest
        case redLighter
        case red
        case redDarker
        case redDarkest
        case magentaLightest
        case magentaLighter
        case magenta
        case magentaDarker
        case magentaDarkest
        case other(String)
    }
}
