package com.p7.addons;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;

import java.io.File;
import java.io.FileNotFoundException;

/**
 * Read-only content provider for the downloaded updater APK. The file stays in
 * app-private storage; PackageInstaller receives a temporary read grant only.
 */
public final class UpdateFileProvider extends ContentProvider {
    static final String AUTHORITY = "com.xiaopeng.qa.camera.update";
    private static final String MIME = "application/vnd.android.package-archive";

    static File directory(Context context) {
        File dir = new File(context.getFilesDir(), AppUpdater.UPLOAD_DIR);
        if (!dir.isDirectory()) dir.mkdirs();
        return dir;
    }

    static Uri uriFor(Context context, File file) {
        return new Uri.Builder().scheme("content").authority(AUTHORITY)
                .appendPath(file.getName()).build();
    }

    @Override
    public boolean onCreate() {
        return true;
    }

    @Override
    public String getType(Uri uri) {
        return uri != null && uri.getPath() != null && uri.getPath().endsWith(".apk") ? MIME : null;
    }

    @Override
    public ParcelFileDescriptor openFile(Uri uri, String mode) throws FileNotFoundException {
        if (!"r".equals(mode)) throw new FileNotFoundException("read only");
        return ParcelFileDescriptor.open(checkedFile(uri),ParcelFileDescriptor.MODE_READ_ONLY);
    }

    private File checkedFile(Uri uri) throws FileNotFoundException {
        String name = uri.getLastPathSegment();
        if (!AUTHORITY.equals(uri.getAuthority()) || uri.getPathSegments().size()!=1
                || name == null || !name.matches("[a-f0-9]{64}-P7_VA_P[0-9]+\\.[0-9]+\\.[0-9]+\\.apk"))
            throw new FileNotFoundException("bad name");
        File dir = directory(getContext());
        File file = new File(dir, name);
        try {
            if (!file.getCanonicalFile().getParentFile().equals(dir.getCanonicalFile())
                    || !file.isFile()) {
                throw new FileNotFoundException("not found");
            }
        } catch (FileNotFoundException e) {
            throw e;
        } catch (Exception e) {
            throw new FileNotFoundException("bad path");
        }
        return file;
    }

    @Override
    public Cursor query(Uri uri, String[] projection, String selection, String[] selectionArgs,
                        String sortOrder) {
        try {
            File file=checkedFile(uri);
            String[] cols=projection!=null?projection:new String[]{"_display_name","_size"};
            android.database.MatrixCursor cursor=new android.database.MatrixCursor(cols);
            Object[] row=new Object[cols.length];
            for(int i=0;i<cols.length;i++) {
                if("_display_name".equals(cols[i])) row[i]=file.getName().substring(65);
                if("_size".equals(cols[i])) row[i]=file.length();
            }
            cursor.addRow(row);
            return cursor;
        } catch(FileNotFoundException e) {return null;}
    }

    @Override
    public Uri insert(Uri uri, ContentValues values) {
        throw new UnsupportedOperationException("read only");
    }

    @Override
    public int delete(Uri uri, String selection, String[] selectionArgs) {
        return 0;
    }

    @Override
    public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) {
        return 0;
    }
}
