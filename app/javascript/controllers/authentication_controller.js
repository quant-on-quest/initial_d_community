import { BridgeComponent } from "@hotwired/hotwire-native-bridge"

export default class extends BridgeComponent {
  static component = "authentication"

  connect() {
    super.connect()

    const element = this.bridgeElement
    const authenticated = element.bridgeAttribute("authenticated")
    this.send(authenticated)
  }
}