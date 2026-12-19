# Input and form components

## Label

`Label` is the low-level label building block used internally by Naki input components. Do not place it beside a `TextField`, `AutoCompleteField`, `SegmentedInput`, or `Calendar`; set `InputDecoration.labelText` instead.

Use `Label` directly only for a custom native control that has no built-in label API. Its optional `tooltip` adds an info icon with a bottom `Tooltip` beside the text.

The `fieldId` must exactly match the rendered control ID.

## TextField

Use `TextField` for text, email, URL, password, telephone, search, number, and multiline input.

```dart
TextField(
  id: 'account-email',
  type: InputType.email,
  required: true,
  autofill: Autofill.email,
  autoValidate: true,
  decoration: const InputDecoration(
    labelText: 'Email address',
    placeholderText: 'name@example.com',
    helperText: 'We send receipts to this address.',
    tooltip: 'We never share your email address.',
  ),
  validator: (value) {
    if (!value.contains('@')) return 'Enter a valid email address.';
    return null;
  },
  onTyping: updateEmail,
  leadingIcon: Icon(MaterialIcons.icon_round_add),
  onSubmit: submitEmail,
)
```

IDs must be non-empty and unique. `autoValidate: true` requires a validator. Use `isMultiline: true` with `visibleLines` for a textarea. Use `readOnly` when a value remains focusable and `disable` when it must not be interactive. Do not add a sibling `Label`; `labelText` renders it internally.

`InputDecoration.tooltip` puts an info icon beside the label that shows the text in a bottom `Tooltip` on hover; it appears only when `labelText` is set, and `AutoCompleteField`, `SegmentedInput`, and `Calendar` support it the same way. Do not wrap the label in your own `Tooltip`. Keep essential guidance in `helperText`, since tooltip text is hidden until hover.

Fields use 16px text (`prose-roomy`) and have no hover state by default (`fieldHoverColor` is deprecated). Disabled fields draw text in `--naki-dormant` and the outline in `--naki-dormant-plane`. `style: TextFieldStyle(height:, textColor:, labelColor:, fontSize:, backgroundColor:, placeholderOpacity:)` overrides one field's tokens.

## FormBuilder

Group Naki fields and buttons in a `FormBuilder` and provide a `GlobalNodeKey<HTMLFormElement>`. Import `HTMLFormElement` from `package:universal_web/web.dart` in code shared by server and client builds.

```dart
class _ContactFormState extends State<ContactForm> {
  final formKey = GlobalNodeKey<HTMLFormElement>();

  @override
  Component build(BuildContext context) {
    return FormBuilder(
      formKey: formKey,
      name: 'contact',
      spacing: 16,
      bypassValidation: true,
      children: [
        TextField(
          id: 'contact-name',
          type: InputType.text,
          required: true,
          decoration: const InputDecoration(labelText: 'Name'),
        ),
        Button.text(
          'Send',
          validateForm: true,
          onTap: submitContactForm,
        ),
      ],
    );
  }
}
```

The children list must not be empty. Set `direction: Direction.horizontal` only when controls remain usable at narrow widths. A button cannot set both `validateForm` and `resetForm`.

## AutoCompleteField

Filter a fixed list while the user types and receive the selected string. The open suggestion menu sits in the browser's top layer, so a parent with `overflow: hidden` or `auto` never clips it.

```dart
AutoCompleteField(
  id: 'shipping-city',
  options: const ['Abuja', 'Accra', 'Lagos', 'Nairobi'],
  required: true,
  decoration: const InputDecoration(
    labelText: 'City',
    placeholderText: 'Start typing a city',
  ),
  dropdownMaxHeight: const Dim.px(240),
  onSelected: updateCity,
)
```

Options must not be empty. The component renders a `TextField`, including the label from `InputDecoration`. Supply a validator when enabling `autoValidate`. Its suggestions support keyboard navigation; preserve that behavior when styling or wrapping it. `style` (`TextFieldStyle`) is forwarded to the inner field and `menuStyle` (`DropdownStyle`) styles the suggestion menu.

## SegmentedInput

Collect OTP, PIN, or short fixed-length character sequences.

```dart
SegmentedInput(
  id: 'verification-code',
  length: 6,
  type: SegmentedInputType.number,
  required: true,
  decoration: const InputDecoration(
    labelText: 'Verification code',
    helperText: 'Enter or paste the six-digit code.',
  ),
  onChanged: updateCode,
  onCompleted: verifyCode,
)
```

Use `initialValue` for the initial uncontrolled value and `value` for controlled updates. Set `obscureText` or `SegmentedInputType.password` for private entry. The component renders one internal label associated with the first segment; do not add another label. `style: SegmentedInputStyle(...)` sets segment size, gap, borders, state colours and text style; its `errorBorderColor` wins over the decoration's error colour.

## Calendar

Select a date, time, both, or a date range through an accessible dialog-backed picker.

```dart
Calendar(
  id: 'appointment-time',
  type: CalendarType.both,
  required: true,
  minimum: DateTime.now(),
  decoration: const InputDecoration(
    labelText: 'Appointment',
    placeholderText: 'Choose a date and time',
    helperText: 'Times are shown in your local timezone.',
  ),
  onSelected: updateAppointment,
)
```

`minimum` must not be after `maximum`, and `initialValue` and `initialRange` must fall within those bounds. Enabling `autoValidate` requires `validator` or `rangeValidator`. When providing a custom `child` trigger, keep its purpose clear; the component supplies dialog-related ARIA metadata and gesture handling around it. The label comes from `InputDecoration`.

### Date ranges

Use `CalendarType.range` with `initialRange`, `onSelectedRange`, and `rangeValidator`. `onSelected` is not called for range calendars, and `validator` receives only the start date.

```dart
Calendar(
  id: 'trip-dates',
  type: CalendarType.range,
  initialRange: [tripStart, tripEnd],
  autoValidate: true,
  rangeValidator: (days) {
    if (days == null) return 'Select your travel dates';
    if (days.length > 14) return 'Maximum 14 days allowed';
    return null;
  },
  onSelectedRange: updateTripDates,
  decoration: const InputDecoration(labelText: 'Travel dates'),
)
```

`onSelectedRange` and `rangeValidator` receive every day from start through end in ascending order; use `days.first` and `days.last` for the endpoints. `rangeValidator` receives `null` when nothing is selected. `initialRange` accepts dates in any order and ignores their time: the earliest and latest dates set the range, and a single date is a one-day range. Do not expand the range yourself with `Duration(days: 1)`, because that drifts across daylight saving changes; use `start.daysThrough(end)`.

`Ok` stays disabled until the range has an end date, and every way of closing the picker other than `Ok` discards an unconfirmed selection. The picker closes only from `Ok`, `Cancel`, `Escape` or its trigger; a tap outside leaves it open. Native forms receive the start date under the calendar's `id` and the end date under `{id}_end`, both as `yyyy-MM-dd`; both are present in the form data read inside `onChange`. The clear button empties the field and shows the `required` error when applicable.
