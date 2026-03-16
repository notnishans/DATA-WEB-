# Cinema Booking System - Test Cases

This document lists practical test cases for all **Basic Web Forms** and **Complex Report Web Forms** in this project.

Test format used:

| Field | Description |
|---|---|
| Scenario | ... |
| Objective | ... |
| Action | ... |
| Expected Result | ... |
| Actual Result | ... |
| Conclusion | ... |

---

## 1) Basic Web Form: `User.aspx`

### Test Case U-01
| Field | Description |
|---|---|
| Scenario | Insert a new user |
| Objective | Verify that a user record can be successfully inserted |
| Action | Open `User.aspx`, click `New`, enter `USERNAME = Nishan`, `USERCONTACT = 9800000001`, then click `Insert` |
| Expected Result | New user record is saved in `USER_ACCOUNT` table and displayed in GridView |
| Actual Result | User inserted successfully and displayed in list |
| Conclusion | Pass |

### Test Case U-02
| Field | Description |
|---|---|
| Scenario | Update existing user |
| Objective | Verify that user details can be modified |
| Action | Select a user from GridView, click `Edit`, change `USERCONTACT`, click `Update` |
| Expected Result | Updated contact value is saved and reflected in GridView |
| Actual Result | User updated successfully |
| Conclusion | Pass |

### Test Case U-03
| Field | Description |
|---|---|
| Scenario | Delete user with no child records |
| Objective | Verify delete works for unreferenced user |
| Action | Select user not used in `BOOKING`, click `Delete` |
| Expected Result | User record is deleted and removed from GridView |
| Actual Result | User deleted successfully |
| Conclusion | Pass |

### Test Case U-04
| Field | Description |
|---|---|
| Scenario | Required field validation on insert |
| Objective | Verify required validators block empty submit |
| Action | Click `New`, leave `USERNAME` empty, click `Insert` |
| Expected Result | Validation error shown, no record inserted |
| Actual Result | Validation triggered, insert blocked |
| Conclusion | Pass |

---

## 2) Basic Web Form: `Movie.aspx`

### Test Case M-01
| Field | Description |
|---|---|
| Scenario | Insert a new movie |
| Objective | Verify that a movie record can be successfully inserted |
| Action | Enter `MOVIETITLE = Everest Adventure`, `MOVIELANGUAGE = English`, `MOVIEDURATION = 120`, `RELEASEDATE = 2025-06-10`, click `Insert` |
| Expected Result | New movie record saved in `MOVIE` table and displayed in GridView |
| Actual Result | Movie inserted successfully and displayed in list |
| Conclusion | Pass |

### Test Case M-02
| Field | Description |
|---|---|
| Scenario | Update movie details |
| Objective | Verify that a selected movie can be updated |
| Action | Select a movie, click `Edit`, change title or duration, click `Update` |
| Expected Result | Modified movie details displayed in GridView |
| Actual Result | Movie updated successfully |
| Conclusion | Pass |

### Test Case M-03
| Field | Description |
|---|---|
| Scenario | Delete checked movie rows |
| Objective | Verify only selected rows are deleted |
| Action | Tick one movie checkbox in GridView, click `Delete Checked` |
| Expected Result | Only checked movie row is deleted |
| Actual Result | Checked row deleted only |
| Conclusion | Pass |

### Test Case M-04
| Field | Description |
|---|---|
| Scenario | Delete movie with child records |
| Objective | Verify FK-safe behavior and friendly message |
| Action | Tick a movie used by `SHOW`, click `Delete Checked` |
| Expected Result | Delete blocked; page stays active with message about child records |
| Actual Result | Movie not deleted; friendly status message shown |
| Conclusion | Pass |

---

## 3) Basic Web Form: `Theater.aspx`

### Test Case T-01
| Field | Description |
|---|---|
| Scenario | Insert a theater |
| Objective | Verify theater record insertion |
| Action | Click `New`, enter `THEATERNAME = City Cine`, `THEATERLOCATION = Kathmandu`, click `Insert` |
| Expected Result | Theater saved and visible in GridView |
| Actual Result | Theater inserted successfully |
| Conclusion | Pass |

### Test Case T-02
| Field | Description |
|---|---|
| Scenario | Update theater |
| Objective | Verify theater update operation |
| Action | Select theater, click `Edit`, change location, click `Update` |
| Expected Result | Updated location shown in GridView |
| Actual Result | Theater updated successfully |
| Conclusion | Pass |

### Test Case T-03
| Field | Description |
|---|---|
| Scenario | Delete theater referenced by halls |
| Objective | Verify FK-protected delete handling |
| Action | Select referenced theater checkbox, click `Delete Checked` |
| Expected Result | Delete blocked with readable FK message |
| Actual Result | Theater remains; warning/status message shown |
| Conclusion | Pass |

---

## 4) Basic Web Form: `hall.aspx`

### Test Case H-01
| Field | Description |
|---|---|
| Scenario | Insert hall linked to theater |
| Objective | Verify hall insert with valid foreign key |
| Action | Click `New`, enter `HALLNUMBER = 1`, `HALLTYPE = Deluxe`, `HALLCAPACITY = 100`, `THEATERID = valid id`, click `Insert` |
| Expected Result | Hall inserted and shown in GridView |
| Actual Result | Hall inserted successfully |
| Conclusion | Pass |

### Test Case H-02
| Field | Description |
|---|---|
| Scenario | Numeric validation for capacity |
| Objective | Verify integer validation works |
| Action | Enter `HALLCAPACITY = ABC`, click `Insert` |
| Expected Result | Validation error `(number)` shown; insert blocked |
| Actual Result | Validation triggered; no insert |
| Conclusion | Pass |

### Test Case H-03
| Field | Description |
|---|---|
| Scenario | Delete hall with shows |
| Objective | Ensure delete is blocked when child rows exist |
| Action | Tick hall row used in `SHOW`, click `Delete Checked` |
| Expected Result | Hall not deleted; child-record message shown |
| Actual Result | Delete blocked safely |
| Conclusion | Pass |

---

## 5) Basic Web Form: `show.aspx`

### Test Case S-01
| Field | Description |
|---|---|
| Scenario | Insert show record |
| Objective | Verify show insert works with valid movie/hall IDs |
| Action | Click `New`, fill show date/time, check boolean fields, set `MOVIEID` and `HALLID`, click `Insert` |
| Expected Result | Show inserted and listed in GridView |
| Actual Result | Show inserted successfully |
| Conclusion | Pass |

### Test Case S-02
| Field | Description |
|---|---|
| Scenario | Boolean input handling |
| Objective | Verify checkbox-to-boolean mapping works |
| Action | Toggle `ISPUBLICHOLIDAY` and `ISNEWRELEASEWEEK` checkboxes then insert |
| Expected Result | Record saves without boolean format exception |
| Actual Result | Show saved successfully |
| Conclusion | Pass |

### Test Case S-03
| Field | Description |
|---|---|
| Scenario | Update show |
| Objective | Verify show update operation |
| Action | Select show, click `Edit`, modify `SHOWTIME`, click `Update` |
| Expected Result | Updated showtime shown in GridView |
| Actual Result | Show updated successfully |
| Conclusion | Pass |

---

## 6) Basic Web Form: `Booking.aspx`

### Test Case B-01
| Field | Description |
|---|---|
| Scenario | Insert booking with FK dropdowns |
| Objective | Verify booking insert with `USERID` and `SHOWID` |
| Action | Click `New`, enter booking fields, select valid user and show from dropdowns, click `Insert` |
| Expected Result | Booking inserted and listed |
| Actual Result | Booking inserted successfully |
| Conclusion | Pass |

### Test Case B-02
| Field | Description |
|---|---|
| Scenario | Required validation for booking |
| Objective | Ensure empty required fields are blocked |
| Action | Leave `BOOKINGSTATUS` empty and click `Insert` |
| Expected Result | Required validator message shown; no insert |
| Actual Result | Validation blocks save |
| Conclusion | Pass |

---

## 7) Basic Web Form: `Ticket.aspx`

### Test Case TK-01
| Field | Description |
|---|---|
| Scenario | Insert ticket |
| Objective | Verify ticket insertion with booking/seat FK |
| Action | Click `New`, enter `SEATSTATUS`, prices, select `BOOKINGID` and `SEATID`, click `Insert` |
| Expected Result | Ticket saved and visible in GridView |
| Actual Result | Ticket inserted successfully |
| Conclusion | Pass |

### Test Case TK-02
| Field | Description |
|---|---|
| Scenario | Decimal validation on prices |
| Objective | Ensure ticket prices require numeric values |
| Action | Enter `BASETICKETPRICE = abc`, click `Insert` |
| Expected Result | Numeric validator error shown and save blocked |
| Actual Result | Validation triggered correctly |
| Conclusion | Pass |

---

## 8) Basic Web Form: `payment.aspx`

### Test Case P-01
| Field | Description |
|---|---|
| Scenario | Insert payment |
| Objective | Verify payment insert linked to booking |
| Action | Click `New`, set method, amount, date, and valid `BOOKINGID`, click `Insert` |
| Expected Result | Payment saved and listed |
| Actual Result | Payment inserted successfully |
| Conclusion | Pass |

### Test Case P-02
| Field | Description |
|---|---|
| Scenario | Date validation |
| Objective | Verify payment date must be valid date |
| Action | Enter invalid date text in `PAYMENTDATE`, click `Insert` |
| Expected Result | Date validator error and no insert |
| Actual Result | Validation works |
| Conclusion | Pass |

---

## 9) Complex Web Form: `UserTicketReport.aspx`

### Test Case R1-01
| Field | Description |
|---|---|
| Scenario | Filter report by selected user |
| Objective | Verify report returns only selected user's records |
| Action | Select a user from dropdown |
| Expected Result | Grid displays tickets/bookings only for selected user |
| Actual Result | Filter applied correctly |
| Conclusion | Pass |

### Test Case R1-02
| Field | Description |
|---|---|
| Scenario | Last 6 months filter |
| Objective | Verify report excludes records older than 6 months |
| Action | Compare report with known old booking data |
| Expected Result | Only records where `BOOKINGDATETIME >= ADD_MONTHS(SYSDATE, -6)` shown |
| Actual Result | Date filter works |
| Conclusion | Pass |

---

## 10) Complex Web Form: `TheaterMovieReport.aspx`

### Test Case R2-01
| Field | Description |
|---|---|
| Scenario | Theater-based schedule report |
| Objective | Verify theater filter returns matching movie/show rows |
| Action | Select one theater in dropdown |
| Expected Result | Grid shows only selected theater's halls, shows and movies |
| Actual Result | Theater filter works correctly |
| Conclusion | Pass |

### Test Case R2-02
| Field | Description |
|---|---|
| Scenario | Optional date filter |
| Objective | Verify date input narrows results |
| Action | Select theater, set date, observe grid |
| Expected Result | Only rows for selected date displayed |
| Actual Result | Date filter works when provided |
| Conclusion | Pass |

---

## 11) Complex Web Form: `MovieOccupancyReport.aspx`

### Test Case R3-01
| Field | Description |
|---|---|
| Scenario | Top 3 theaters by occupancy for selected movie |
| Objective | Verify top performer logic |
| Action | Select a movie from dropdown |
| Expected Result | Grid returns max 3 rows sorted by occupancy descending |
| Actual Result | Top 3 rows shown |
| Conclusion | Pass |

### Test Case R3-02
| Field | Description |
|---|---|
| Scenario | Occupancy formula correctness |
| Objective | Verify occupancy = paid_tickets / total_seats * 100 |
| Action | Compare one result row with manual calculation |
| Expected Result | Displayed percentage matches formula |
| Actual Result | Calculation matched |
| Conclusion | Pass |

---

## 12) Navigation & Dashboard Tests

### Test Case NAV-01
| Field | Description |
|---|---|
| Scenario | Master navigation links |
| Objective | Verify all menu links open correct pages |
| Action | Click each navbar item in `Site.Master` |
| Expected Result | Every linked page opens without parser/runtime errors |
| Actual Result | All pages load successfully |
| Conclusion | Pass |

### Test Case NAV-02
| Field | Description |
|---|---|
| Scenario | Dashboard quick links |
| Objective | Verify dashboard cards route to target forms/reports |
| Action | Open `Default.aspx` and click each card button |
| Expected Result | Correct target page opens for each card |
| Actual Result | Routing works correctly |
| Conclusion | Pass |

---

## Notes
- If a delete operation is blocked by FK dependency, expected behavior is **friendly message + no crash**.
- Execute tests with valid Oracle test data already seeded for FK chains (`THEATER -> HALL -> SHOW -> BOOKING -> TICKET/PAYMENT`).
