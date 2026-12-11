/**
 * AES-256-GCM Application-Layer Data Security Service — KrishiSetu
 *
 * Uses the standard Web Crypto API (crypto.subtle) with zero third-party dependencies:
 * - Cipher: AES-256-GCM (256-bit key, 96-bit CSPRNG IV, 128-bit authentication tag)
 * - Key Derivation: PBKDF2 with SHA-256 (100,000 iterations, 128-bit random salt)
 */

const TEXT_ENCODER = new TextEncoder();
const TEXT_DECODER = new TextDecoder();
const PBKDF2_ITERATIONS = 100000;
const IV_LENGTH_BYTES = 12;
const SALT_LENGTH_BYTES = 16;

function getWebCrypto() {
  const cryptoApi = typeof globalThis !== 'undefined' ? globalThis.crypto : null;
  if (!cryptoApi || !cryptoApi.subtle || typeof cryptoApi.getRandomValues !== 'function') {
    throw new Error('Web Crypto API (AES-256-GCM) is unavailable in this environment.');
  }
  return cryptoApi;
}

function bytesToBase64(bytes) {
  let binary = '';
  for (let i = 0; i < bytes.length; i++) {
    binary += String.fromCharCode(bytes[i]);
  }
  if (typeof btoa === 'function') {
    return btoa(binary);
  }
  return Buffer.from(bytes).toString('base64');
}

function base64ToBytes(b64) {
  if (typeof atob === 'function') {
    const binary = atob(b64);
    const bytes = new Uint8Array(binary.length);
    for (let i = 0; i < binary.length; i++) {
      bytes[i] = binary.charCodeAt(i);
    }
    return bytes;
  }
  return new Uint8Array(Buffer.from(b64, 'base64'));
}

export function isAesGcmSupported() {
  try {
    const c = getWebCrypto();
    return Boolean(c && c.subtle);
  } catch {
    return false;
  }
}

/**
 * Derives a 256-bit AES-GCM CryptoKey from a passphrase and 16-byte salt using PBKDF2-SHA256.
 */
export async function deriveAes256Key(passphrase, saltBytes) {
  if (!passphrase || typeof passphrase !== 'string') {
    throw new Error('A non-empty passphrase is required for key derivation.');
  }
  const cryptoApi = getWebCrypto();
  const baseKey = await cryptoApi.subtle.importKey(
    'raw',
    TEXT_ENCODER.encode(passphrase),
    { name: 'PBKDF2' },
    false,
    ['deriveKey']
  );

  return cryptoApi.subtle.deriveKey(
    {
      name: 'PBKDF2',
      salt: saltBytes,
      iterations: PBKDF2_ITERATIONS,
      hash: 'SHA-256'
    },
    baseKey,
    { name: 'AES-GCM', length: 256 },
    false,
    ['encrypt', 'decrypt']
  );
}

/**
 * Encrypts a UTF-8 string using AES-256-GCM.
 * Returns a versioned envelope containing salt, 96-bit IV, and authenticated ciphertext.
 */
export async function encryptAes256Gcm(plaintext, passphrase) {
  if (plaintext === null || plaintext === undefined) {
    throw new Error('Plaintext cannot be null or undefined.');
  }
  const cryptoApi = getWebCrypto();
  const salt = cryptoApi.getRandomValues(new Uint8Array(SALT_LENGTH_BYTES));
  const iv = cryptoApi.getRandomValues(new Uint8Array(IV_LENGTH_BYTES));
  const key = await deriveAes256Key(passphrase, salt);

  const encryptedBuffer = await cryptoApi.subtle.encrypt(
    {
      name: 'AES-GCM',
      iv,
      tagLength: 128
    },
    key,
    TEXT_ENCODER.encode(String(plaintext))
  );

  return {
    v: 1,
    alg: 'AES-256-GCM',
    kdf: 'PBKDF2-SHA256',
    iterations: PBKDF2_ITERATIONS,
    salt: bytesToBase64(salt),
    iv: bytesToBase64(iv),
    ciphertext: bytesToBase64(new Uint8Array(encryptedBuffer))
  };
}

/**
 * Decrypts an AES-256-GCM envelope and verifies its 128-bit authentication tag.
 * Throws if tampered or if passphrase does not match.
 */
export async function decryptAes256Gcm(envelope, passphrase) {
  if (!envelope || envelope.alg !== 'AES-256-GCM' || !envelope.iv || !envelope.salt || !envelope.ciphertext) {
    throw new Error('Invalid AES-256-GCM payload format.');
  }
  const cryptoApi = getWebCrypto();
  const salt = base64ToBytes(envelope.salt);
  const iv = base64ToBytes(envelope.iv);
  const ciphertext = base64ToBytes(envelope.ciphertext);
  const key = await deriveAes256Key(passphrase, salt);

  try {
    const decryptedBuffer = await cryptoApi.subtle.decrypt(
      {
        name: 'AES-GCM',
        iv,
        tagLength: 128
      },
      key,
      ciphertext
    );
    return TEXT_DECODER.decode(decryptedBuffer);
  } catch {
    throw new Error('AES-256-GCM decryption failed: invalid passphrase or tampered ciphertext.');
  }
}

/**
 * Encrypts selected sensitive object fields in-place into a cloned record.
 */
export async function encryptRecordFields(record, fieldNames, passphrase) {
  if (!record || typeof record !== 'object') return record;
  const result = { ...record };
  for (const field of fieldNames) {
    if (result[field] !== undefined && result[field] !== null && result[field] !== '') {
      const val = typeof result[field] === 'string' ? result[field] : JSON.stringify(result[field]);
      result[field] = JSON.stringify(await encryptAes256Gcm(val, passphrase));
    }
  }
  result._encryption = 'AES-256-GCM';
  return result;
}

/**
 * Decrypts selected sensitive fields from a record encrypted with encryptRecordFields.
 */
export async function decryptRecordFields(record, fieldNames, passphrase) {
  if (!record || typeof record !== 'object') return record;
  const result = { ...record };
  for (const field of fieldNames) {
    if (typeof result[field] === 'string' && result[field].includes('"AES-256-GCM"')) {
      const envelope = JSON.parse(result[field]);
      result[field] = await decryptAes256Gcm(envelope, passphrase);
    }
  }
  return result;
}

export const securityService = {
  isSupported: isAesGcmSupported,
  encrypt: encryptAes256Gcm,
  decrypt: decryptAes256Gcm,
  encryptRecordFields,
  decryptRecordFields,
  getSecurityPosture: () => ({
    webCryptoSupported: isAesGcmSupported(),
    cipher: 'AES-256-GCM (128-bit GCM auth tag)',
    kdf: `PBKDF2-SHA256 (${PBKDF2_ITERATIONS.toLocaleString()} iterations)`,
    ivSizeBits: IV_LENGTH_BYTES * 8,
    transportSecurity: 'HTTPS / TLS 1.3',
    databaseIsolation: 'Supabase Auth JWT + PostgreSQL Row-Level Security (RLS)'
  })
};
