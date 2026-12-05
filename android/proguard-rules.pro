# Keyring's JNI symbol (Java_io_crates_keyring_Keyring_00024Companion_initializeNdkContext) is
# bound by name; R8 must not rename or drop the class or its companion.
-keep class io.crates.keyring.Keyring { *; }
-keep class io.crates.keyring.Keyring$Companion { *; }
