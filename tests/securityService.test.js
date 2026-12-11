import test from 'node:test';
import assert from 'node:assert/strict';
import {
  isAesGcmSupported,
  encryptAes256Gcm,
  decryptAes256Gcm,
  encryptRecordFields,
  decryptRecordFields
} from '../src/services/securityService.js';

test('Web Crypto AES-256-GCM is supported in Node/browser runtime', () => {
  assert.equal(isAesGcmSupported(), true);
});

test('encryptAes256Gcm and decryptAes256Gcm preserve English and Marathi UTF-8 data', async () => {
  const plaintext = 'गट क्र. 142/2 | खाते क्र. 88 | रमेश पाटील';
  const passphrase = 'StrongFarmPassphrase#2026';

  const env1 = await encryptAes256Gcm(plaintext, passphrase);
  const env2 = await encryptAes256Gcm(plaintext, passphrase);

  assert.equal(env1.alg, 'AES-256-GCM');
  assert.equal(env1.kdf, 'PBKDF2-SHA256');
  assert.notEqual(env1.iv, env2.iv, 'Each encryption must use a unique CSPRNG IV');
  assert.notEqual(env1.salt, env2.salt, 'Each encryption must use a unique CSPRNG salt');

  const decrypted = await decryptAes256Gcm(env1, passphrase);
  assert.equal(decrypted, plaintext);
});

test('decryptAes256Gcm rejects wrong passphrase and tampered ciphertext', async () => {
  const env = await encryptAes256Gcm('Survey 55/1', 'CorrectKey!1');

  await assert.rejects(
    () => decryptAes256Gcm(env, 'WrongKey!1'),
    /AES-256-GCM decryption failed/
  );

  const tamperedChar = env.ciphertext[0] === 'A' ? 'B' : 'A';
  const tampered = { ...env, ciphertext: tamperedChar + env.ciphertext.slice(1) };

  await assert.rejects(
    () => decryptAes256Gcm(tampered, 'CorrectKey!1'),
    /AES-256-GCM decryption failed/
  );
});

test('encryptRecordFields and decryptRecordFields protect targeted fields only', async () => {
  const original = {
    district: 'Pune',
    survey_gat_no: '142/2',
    owner_name: 'Suresh Deshmukh'
  };
  const encrypted = await encryptRecordFields(original, ['survey_gat_no', 'owner_name'], 'Pass@123');

  assert.equal(encrypted.district, 'Pune');
  assert.equal(encrypted._encryption, 'AES-256-GCM');
  assert.notEqual(encrypted.survey_gat_no, '142/2');
  assert.ok(encrypted.survey_gat_no.includes('"AES-256-GCM"'));

  const decrypted = await decryptRecordFields(encrypted, ['survey_gat_no', 'owner_name'], 'Pass@123');
  assert.equal(decrypted.survey_gat_no, '142/2');
  assert.equal(decrypted.owner_name, 'Suresh Deshmukh');
});
