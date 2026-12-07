package com.ankit.library_management.helper;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;

import java.util.HashMap;

/**
 * Local user profile. Every personal field is stored encrypted (CryptoHelper, AES-GCM with a
 * Keystore key, column name bound as associated data). Only one profile row is ever kept.
 * DATABASE_VERSION 2: upgrading from the plaintext version drops the old table.
 */
public class DatabaseHandler extends SQLiteOpenHelper {

    private static final int DATABASE_VERSION = 2;
    private static final String DATABASE_NAME = "Library";
    private static final String TABLE_LOGIN = "login";
    private static final String KEY_ID = "id";
    private static final String KEY_id_no = "id_no";
    private static final String KEY_URN = "urn_no";
    private static final String KEY_NAME = "name";
    private static final String KEY_LAST = "surname";
    private static final String KEY_COURSE = "course";
    private static final String KEY_YEAR = "year";
    private static final String KEY_SEMESTER = "semester";
    private static final String KEY_PHONE = "phone";
    private static final String KEY_EMAIL = "email";
    private static final String KEY_Role = "role";
    private static final String KEY_VERIFY = "verify";

    public DatabaseHandler(Context context) {
        super(context, DATABASE_NAME, null, DATABASE_VERSION);
    }

    private static final String CREATE_LOGIN_TABLE = "CREATE TABLE " + TABLE_LOGIN + "("
            + KEY_ID + " INTEGER PRIMARY KEY,"
            + KEY_id_no + " TEXT,"
            + KEY_URN + " TEXT,"
            + KEY_NAME + " TEXT,"
            + KEY_LAST + " TEXT,"
            + KEY_COURSE + " TEXT,"
            + KEY_YEAR + " TEXT,"
            + KEY_SEMESTER + " TEXT,"
            + KEY_PHONE + " TEXT,"
            + KEY_EMAIL + " TEXT UNIQUE,"
            + KEY_Role + " TEXT,"
            + KEY_VERIFY + " TEXT" + ")";

    @Override
    public void onCreate(SQLiteDatabase db) {
        db.execSQL(CREATE_LOGIN_TABLE);
    }

    @Override
    public void onUpgrade(SQLiteDatabase db, int oldVersion, int newVersion) {
        db.execSQL("DROP TABLE IF EXISTS " + TABLE_LOGIN);
        onCreate(db);
    }

    private static void putEnc(ContentValues values, String column, String plain) {
        values.put(column, CryptoHelper.encrypt(plain, column));
    }

    public void addUser(String uid, String id_no, String urn_no, String name, String last, String course, String year, String semester, String phone, String email, String role, String verify) {
        // Only one profile is ever kept: clear any previous row first (no stale identity).
        resetTables();
        SQLiteDatabase db = this.getWritableDatabase();

        ContentValues values = new ContentValues();
        putEnc(values, KEY_id_no, id_no);
        putEnc(values, KEY_URN, urn_no);
        putEnc(values, KEY_NAME, name);
        putEnc(values, KEY_LAST, last);
        putEnc(values, KEY_COURSE, course);
        putEnc(values, KEY_YEAR, year);
        putEnc(values, KEY_SEMESTER, semester);
        putEnc(values, KEY_PHONE, phone);
        putEnc(values, KEY_EMAIL, email);
        putEnc(values, KEY_Role, role);
        putEnc(values, KEY_VERIFY, verify);

        db.insert(TABLE_LOGIN, null, values);
        db.close();
    }

    /** Returns the decrypted profile, or an EMPTY map if there is no row or any field fails authentication. */
    public HashMap<String, String> getUserDetails() {
        HashMap<String, String> user = new HashMap<String, String>();
        String selectQuery = "SELECT  * FROM " + TABLE_LOGIN;

        SQLiteDatabase db = this.getReadableDatabase();
        Cursor cursor = db.rawQuery(selectQuery, null);

        cursor.moveToFirst();
        if (cursor.getCount() > 0) {
            String[] cols = {KEY_id_no, KEY_URN, KEY_NAME, KEY_LAST, KEY_COURSE, KEY_YEAR,
                    KEY_SEMESTER, KEY_PHONE, KEY_EMAIL, KEY_Role, KEY_VERIFY};
            boolean ok = true;
            for (int i = 0; i < cols.length; i++) {
                String v = CryptoHelper.decrypt(cursor.getString(i + 1), cols[i]);
                if (v == null) {
                    ok = false;
                    break;
                }
                user.put(cols[i], v);
            }
            if (!ok) {
                user.clear();
            }
        }
        cursor.close();
        db.close();

        return user;
    }

    public int getRowCount() {
        String countQuery = "SELECT  * FROM " + TABLE_LOGIN;
        SQLiteDatabase db = this.getReadableDatabase();
        Cursor cursor = db.rawQuery(countQuery, null);
        int rowCount = cursor.getCount();
        cursor.close();
        db.close();

        return rowCount;
    }

    public void resetTables() {
        SQLiteDatabase db = this.getWritableDatabase();
        db.delete(TABLE_LOGIN, null, null);
        db.close();
    }

}
