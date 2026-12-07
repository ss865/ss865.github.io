# Substitution Cipher: Encoder / Decoder (Java)

A command-line tool that **encrypts and decrypts messages** using a 52-character substitution key loaded from a file. The key has 26 lowercase letters followed by 26 uppercase letters.

**Tools:** Java  **Skills:** string processing, file I/O, exception handling, input validation

## How it works
- Each letter is swapped for the character at the same position in the key. Decryption does the reverse lookup.
- Upper and lower case are handled separately. Spaces, digits and punctuation pass through unchanged.
- The tool validates the menu choice, rejects any key that isn't exactly 52 characters, and handles missing files without crashing.

```
Input : Hello World, hire me!
Output: Priin Knliy, pslr cr!
```

## Run it
```bash
cd src
javac SubstitutionCipher.java
java SubstitutionCipher    # key file: key.txt
```
