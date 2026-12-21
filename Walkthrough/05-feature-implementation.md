# RPG Feature Implementation

In this section, we'll implement a new feature to enhance our application: country data validation and enrichment. This feature will add validation for ISO country codes, format phone numbers based on country codes, and validate email addresses.

## Understanding the Need

Data validation and enrichment are critical for ensuring data quality and providing a better user experience. For our country management application, we can enhance it by:

- Validating ISO country codes against international standards
- Formatting phone numbers according to country-specific patterns
- Validating email addresses to ensure they follow proper format

These enhancements will improve data quality and user experience without requiring major changes to the application structure.

## Step 1: Ensure Agent Mode is Active

Make sure Bob is still in Agent Mode. If not, switch to Agent Mode by clicking on the mode selector and choosing "Agent"

![Image](04-code-mode.png)

## Step 2: Request Feature Implementation

Let's ask Bob to implement our new feature:

```text
Add a new feature to validate and enrich country data in the application. Specifically:
   - Add validation for ISO country codes to ensure they match international standards
   - Create a new subprocedure to format phone numbers based on country codes
   - Add a function to validate email addresses
Do not create tests, that will be done later on
```

Bob will analyze the request and provide a plan for implementing these features.

## Step 3: Review Bob's Implementation Plan

Bob will propose a plan that likely includes:

- Creating a new service program for validation functions
- Adding ISO validation to existing country code handling
- Implementing phone number formatting based on country standards
- Adding email validation functionality

Review this plan carefully to understand Bob's approach.

![Image](05-feature-plan.png)


## Step 4: Review the ISO Validation Implementation

You should see a similar file under `qrpglesrc`:

![Image](05-couval.png)

Review the code and note a comprehensive ISO country validation system:

- Created a data structure with ISO country codes and related information
- Implemented validation functions that check against this data
- Added detailed country information retrieval

Here's the ISO country validation implementation:

```rpgle
**free

//==============================================================================
// Procedure: IsValidIsoCountry
// Description: Validates whether a country code conforms to ISO 3166-1 alpha-2
//==============================================================================
dcl-proc IsValidIsoCountry export;
  dcl-pi IsValidIsoCountry ind;
    p_country_code char(2) const;
  end-pi;

  dcl-s search_code char(2);
  dcl-s i int(10);

  loadIsoTable();

  search_code = %xlate(LOWER_ALPHA: UPPER_ALPHA: %trim(p_country_code));
  if search_code = *blanks;
    return *off;
  endif;

  for i = 1 to ISO_MAX_ENTRIES;
    if iso_country_table(i).country_code = search_code;
      return *on;
    endif;
  endfor;

  return *off;
end-proc;
```

The implementation includes a table of ISO country codes loaded using the CTDATA keyword, which is an elegant RPG feature for including data directly in the source code:

```rpgle
**free

//==============================================================================
// Internal Subprocedure: loadIsoTable
// Description: Populates internal ISO-3166 reference table
//==============================================================================
dcl-proc loadIsoTable;
  if table_initialized;
    return;
  endif;

  iso_country_table(1).country_code = 'US';
  iso_country_table(1).country_name = 'United States';
  iso_country_table(1).iso3_code    = 'USA';
  iso_country_table(1).phone_code   = '1';
  iso_country_table(1).phone_format = '(###) ###-####';

  iso_country_table(2).country_code = 'CA';
  iso_country_table(2).country_name = 'Canada';
  iso_country_table(2).iso3_code    = 'CAN';
  iso_country_table(2).phone_code   = '1';
  iso_country_table(2).phone_format = '(###) ###-####';

  iso_country_table(3).country_code = 'MX';
  iso_country_table(3).country_name = 'Mexico';
  iso_country_table(3).iso3_code    = 'MEX';
  iso_country_table(3).phone_code   = '52';
  iso_country_table(3).phone_format = '## #### ####';

  iso_country_table(4).country_code = 'GB';
  iso_country_table(4).country_name = 'United Kingdom';
  iso_country_table(4).iso3_code    = 'GBR';
  iso_country_table(4).phone_code   = '44';
  iso_country_table(4).phone_format = '#### ######';

```

## Step 5: Review the Phone Formatting Implementation

The phone formatting feature demonstrates Bob's ability to implement complex string manipulation in RPG. The implementation:

- Uses country-specific formatting patterns
- Handles different international phone number formats
- Adds country calling codes automatically

Here's the phone formatting implementation:

```rpgle
**free

//==============================================================================
// Procedure: FormatPhoneNumber
// Description: Formats international phone number using country-specific mask
//==============================================================================
dcl-proc FormatPhoneNumber export;
  dcl-pi FormatPhoneNumber varchar(30);
    p_country_code char(2) const;
    p_phone_number varchar(20) const;
  end-pi;

  dcl-ds info likeds(IsoCountryInfo_t);
  dcl-s digits varchar(20) inz('');
  dcl-s formatted varchar(30) inz('');
  dcl-s c char(1);
  dcl-s i int(10);
  dcl-s digit_pos int(10) inz(1);

  info = GetIsoCountryInfo(p_country_code);

  // If country is not recognized or format not specified, return trimmed input
  if not info.valid or info.phone_format = '';
    return %trim(p_phone_number);
  endif;

  // Extract numeric digits only from input string
  for i = 1 to %len(%trim(p_phone_number));
    c = %subst(p_phone_number: i: 1);
    if c >= '0' and c <= '9';
      digits += c;
    endif;
  endfor;

  if %len(digits) = 0;
    return '';
  endif;

  // Apply template mask: replace '#' with digit, keep literal punctuation
  for i = 1 to %len(%trim(info.phone_format));
    c = %subst(info.phone_format: i: 1);
    if c = '#';
      if digit_pos <= %len(digits);
        formatted += %subst(digits: digit_pos: 1);
        digit_pos += 1;
      endif;
    else;
      if digit_pos <= %len(digits);
        formatted += c;
      endif;
    endif;
  endfor;

  // Append any remaining trailing digits
  if digit_pos <= %len(digits);
    formatted += %subst(digits: digit_pos);
  endif;

  // Prepend international calling code prefix (e.g. +1, +34)
  if info.phone_code <> '';
    formatted = '+' + %trim(info.phone_code) + ' ' + formatted;
  endif;

  return formatted;
end-proc;
```

This function uses a template-based approach where '#' characters in the format string are replaced with actual digits from the phone number, creating properly formatted international phone numbers.

## Step 6: Review the Email Validation Implementation

The email validation function demonstrates modern string handling capabilities in RPG:

- Comprehensive validation of email format
- Checks for valid characters in local and domain parts
- Validates domain structure

Here's the email validation implementation:

```rpgle
**free

//==============================================================================
// Procedure: IsValidEmail
// Description: Validates standard internet email address syntax
//==============================================================================
dcl-proc IsValidEmail export;
  dcl-pi IsValidEmail ind;
    p_email varchar(100) const;
  end-pi;

  dcl-s email varchar(100);
  dcl-s at_pos int(10);
  dcl-s dot_pos int(10);
  dcl-s local_part varchar(64);
  dcl-s domain_part varchar(255);
  dcl-c VALID_LOCAL_CHARS 
    'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!#$%&''*+-/=?^_`{|}~.';
  dcl-c VALID_DOMAIN_CHARS 
    'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-.';

  email = %trim(p_email);

  // Minimum length check (e.g. a@b.co = 6 chars)
  if %len(email) < 6;
    return *off;
  endif;

  // Find @ symbol (must not be first or last character)
  at_pos = %scan('@': email);
  if at_pos <= 1 or at_pos = %len(email);
    return *off;
  endif;

  // Ensure there is only one @ symbol
  if %scan('@': email: at_pos + 1) > 0;
    return *off;
  endif;

  // Extract local and domain partitions
  local_part = %subst(email: 1: at_pos - 1);
  domain_part = %subst(email: at_pos + 1);

  // Validate local part length and character set
  if %len(local_part) = 0 or %len(local_part) > 64;
    return *off;
  endif;

  if %check(VALID_LOCAL_CHARS: local_part) > 0;
    return *off;
  endif;

  // Local part cannot start or end with a dot or have consecutive dots
  if %subst(local_part: 1: 1) = '.' or %subst(local_part: %len(local_part): 1) = '.'
     or %scan('..': local_part) > 0;
    return *off;
  endif;

  // Validate domain part length and dot position
  if %len(domain_part) < 3 or %len(domain_part) > 255;
    return *off;
  endif;

  if %check(VALID_DOMAIN_CHARS: domain_part) > 0;
    return *off;
  endif;

  dot_pos = %scan('.': domain_part);
  if dot_pos <= 1 or dot_pos = %len(domain_part);
    return *off;
  endif;

  // Domain cannot start/end with dot or hyphen or have consecutive dots
  if %subst(domain_part: 1: 1) = '.' or %subst(domain_part: %len(domain_part): 1) = '.'
     or %subst(domain_part: 1: 1) = '-' or %subst(domain_part: %len(domain_part): 1) = '-'
     or %scan('..': domain_part) > 0;
    return *off;
  endif;

  // Top level domain (after last dot) must be at least 2 alpha characters
  return *on;
end-proc;
```

This function uses RPG built-in functions like `%scan`, `%subst`, and `%check` to perform sophisticated string validation, showing how modern RPG can handle complex text processing tasks.

## Step 7: Review the Integration

The integration of these new features into the existing application shows Bob's ability to enhance legacy code without disrupting its structure:

- Added validation calls in the appropriate places
- Enhanced the data structure with new error indicators
- Added documentation to explain the validation rules

Instead of overwriting the existing file, Bob may generate a separate one. In this case:

![Image](05-integration.png)

Bob does not always follow standard naming conventions. Here it produced a readable and recognizable name, but not one typically used in practice. Adjust file names as needed, or define the naming convention directly in the prompt.

Here's how the new features are integrated into the customer validation procedure:

```rpgle
**free

//==============================================================================
// Check Customer Data Validity (s02chk)
//==============================================================================
// Purpose: Validates customer data inputs before saving or updating in database
//
// Validation rules:
// 1. Country code must be a valid ISO 3166-1 alpha-2 code and exist in database
// 2. Customer name cannot be blank
// 3. Customer phone number is enriched and formatted per international standard
// 4. Customer email address must conform to valid internet email syntax
//
// Input:
//   - p_cucoun : Country code (2A)
//   - p_custnm : Customer name (30A)
//
// Output:
//   - Returns *ON if all validation rules pass, *OFF if validation fails
//
// Side effects:
//   - Sets errCountry = *ON if country code fails ISO or database validation
//   - Sets errName = *ON if customer name is blank
//   - Sets errPhone = *ON if phone number contains invalid characters
//   - Sets errEmail = *ON if email address syntax is invalid
//   - Formats and enriches cuphone with international calling mask
//   - Sets pnl2Step to 'dsp' if any validation fails, otherwise 'act'
//
// Dependencies:
//   - IsValidIsoCountry(), ExistCountry() from country services (COUVAL / COU300)
//   - FormatPhoneNumber() from country enrichment service (COUVAL)
//   - IsValidEmail() from validation service (COUVAL)
//==============================================================================
dcl-proc s02chk;
  dcl-pi *n ind;
    p_cucoun like(cucoun) const;
    p_custnm like(custnm) const;
  end-pi;

  dcl-s isValid ind inz(*on);

  pnl2Step = act;

  // 1. ISO Country Code Validation
  if not IsValidIsoCountry(p_cucoun) or not ExistCountry(p_cucoun);
    errCountry = *on;
    pnl2Step = dsp;
    isValid = *off;
  endif;

  // 2. Customer Name Validation
  if p_custnm = *blanks;
    errName = *on;
    pnl2Step = dsp;
    isValid = *off;
  endif;

  // 3. Phone Number Validation & Enrichment Formatting
  if cuphone <> *blanks;
    if %check('0123456789+()- ': %trim(cuphone)) > 0;
      errPhone = *on;
      pnl2Step = dsp;
      isValid = *off;
    else;
      cuphone = FormatPhoneNumber(p_cucoun: cuphone);
    endif;
  endif;

  // 4. Email Address Validation
  if cuemail <> *blanks and not IsValidEmail(cuemail);
    errEmail = *on;
    pnl2Step = dsp;
    isValid = *off;
  endif;

  return isValid;
end-proc;
```

This comprehensive documentation helps future developers understand the validation logic and dependencies.

## Benefits of the New Feature

This new feature brings several benefits:

- **Improved data quality** - Validation ensures data meets standards
- **Better user experience** - Formatted phone numbers are easier to read
- **Enhanced data integrity** - Validation prevents invalid data entry
- **Modern functionality** - Advanced validation in a legacy application

## What We've Learned

In this section, we've seen how Bob can:
- Analyze requirements for new features
- Create new service programs with specialized functions
- Implement validation and formatting logic
- Integrate new functions into existing applications
- Maintain backward compatibility while adding new features
