import Component from "@glimmer/component"
import { select } from "@ui-sdk/core/select"
import { usePart, type PartSignature } from "../use-part"

/** Scrolls the list up while the pointer rests on it. Hidden while the list is at its top. */
class SelectScrollUpArrow extends Component<
  PartSignature<typeof select, "scroll-up-arrow", HTMLDivElement>
> {
  part = usePart(this, () => this.args.handle, "scroll-up-arrow")

  <template>
    {{#if @render}}
      {{yield this.part.yielded}}
    {{else}}
      <div ...attributes {{this.part.modifier}}>{{yield
          this.part.yielded
        }}</div>
    {{/if}}
  </template>
}

export default SelectScrollUpArrow
