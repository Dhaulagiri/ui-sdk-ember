import { Check, ChevronDown, ChevronUp } from "lucide"
import { Field } from "ember-ui-sdk/field"
import { Select } from "ember-ui-sdk/select"
import { icon } from "../../../shared/ember/icon"

const timezones = [
  {
    label: "North America",
    items: [
      { value: "est", label: "Eastern Standard Time" },
      { value: "cst", label: "Central Standard Time" },
      { value: "mst", label: "Mountain Standard Time" },
      { value: "pst", label: "Pacific Standard Time" },
      { value: "akst", label: "Alaska Standard Time" },
      { value: "hst", label: "Hawaii Standard Time" },
    ],
  },
  {
    label: "Europe & Africa",
    items: [
      { value: "gmt", label: "Greenwich Mean Time" },
      { value: "cet", label: "Central European Time" },
      { value: "eet", label: "Eastern European Time" },
      { value: "west", label: "Western European Summer Time" },
      { value: "cat", label: "Central Africa Time" },
      { value: "eat", label: "East Africa Time" },
    ],
  },
  {
    label: "Asia",
    items: [
      { value: "msk", label: "Moscow Time" },
      { value: "ist", label: "India Standard Time" },
      { value: "cst-china", label: "China Standard Time" },
      { value: "jst", label: "Japan Standard Time" },
      { value: "kst", label: "Korea Standard Time" },
      { value: "ist-indonesia", label: "Indonesia Central Standard Time" },
    ],
  },
  {
    label: "Australia & Pacific",
    items: [
      { value: "awst", label: "Australian Western Standard Time" },
      { value: "acst", label: "Australian Central Standard Time" },
      { value: "aest", label: "Australian Eastern Standard Time" },
      { value: "nzst", label: "New Zealand Standard Time" },
      { value: "fjt", label: "Fiji Time" },
    ],
  },
]

<template>
  <Field as |f|>
    <f.Label>Time zone</f.Label>
    <Select @placeholder="Select a time zone" as |s|>
      <s.Trigger @field={{f.field}}>
        <s.Value />
        {{icon ChevronDown}}
      </s.Trigger>
      <s.Content>
        <s.ScrollUpArrow>{{icon ChevronUp}}</s.ScrollUpArrow>
        <s.List>
          {{#each timezones key="label" as |zone|}}
            <s.Group as |group|>
              <group.Label>{{zone.label}}</group.Label>
              {{#each zone.items key="value" as |option|}}
                <group.Item @value={{option.value}} as |item|>
                  {{option.label}}
                  <item.Indicator>{{icon Check}}</item.Indicator>
                </group.Item>
              {{/each}}
            </s.Group>
          {{/each}}
        </s.List>
        <s.ScrollDownArrow>{{icon ChevronDown}}</s.ScrollDownArrow>
      </s.Content>
    </Select>
  </Field>
</template>
