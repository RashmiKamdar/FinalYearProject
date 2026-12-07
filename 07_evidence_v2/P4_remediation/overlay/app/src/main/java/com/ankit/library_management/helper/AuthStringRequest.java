package com.ankit.library_management.helper;

import android.content.Intent;

import com.android.volley.AuthFailureError;
import com.android.volley.Response;
import com.android.volley.VolleyError;
import com.android.volley.toolbox.StringRequest;
import com.ankit.library_management.LoginActivity;
import com.ankit.library_management.MyApplication;

import java.util.HashMap;
import java.util.Map;

/**
 * StringRequest that sends the session token on every API call (NIC 4.2: token-based
 * authorization, token per call) and returns the user to the login screen when the
 * server answers 401 (token expired or invalid).
 */
public class AuthStringRequest extends StringRequest {

    public AuthStringRequest(int method, String url,
                             Response.Listener<String> listener,
                             Response.ErrorListener errorListener) {
        super(method, url, listener, errorListener);
    }

    @Override
    public Map<String, String> getHeaders() throws AuthFailureError {
        Map<String, String> headers = new HashMap<String, String>(super.getHeaders());
        String token = SessionManager.currentToken();
        if (token != null) {
            headers.put("Authorization", "Bearer " + token);
        }
        return headers;
    }

    @Override
    public void deliverError(VolleyError error) {
        boolean unauthorized = error != null && error.networkResponse != null
                && error.networkResponse.statusCode == 401;
        String url = getUrl();
        if (unauthorized && url != null && !url.endsWith("login.php")) {
            MyApplication app = MyApplication.getInstance();
            if (app != null) {
                new SessionManager(app).setLogin(false);
                new DatabaseHandler(app).resetTables();
                Intent i = new Intent(app, LoginActivity.class);
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
                app.startActivity(i);
            }
        }
        super.deliverError(error);
    }
}
