#import "../calendar.typ": calendar
#import "../shapes.typ": add_check_poly

#set page("us-letter", flipped: true, margin: 4%)
#set text(size: 13pt)

#show: calendar.with(
  year: 2027,
  weekstart_is_monday: false,
  daily: _ => {
    add_check_poly(0, 20)
    add_check_poly(1, 4)
    add_check_poly(2, 6)
  },
)
