package kr.testpanda.guest;
import android.content.*;import android.content.pm.ProviderInfo;import android.database.Cursor;import android.net.Uri;import kr.testpanda.bridge.Bridge;
public final class GuestProvider extends ContentProvider {
 @Override public void attachInfo(Context c,ProviderInfo i){super.attachInfo(Bridge.guestContext(c),i);}
 @Override public boolean onCreate(){Bridge.providerReady();return true;}
 @Override public Cursor query(Uri u,String[] p,String s,String[] a,String o){return null;}
 @Override public String getType(Uri u){return null;}
 @Override public Uri insert(Uri u,ContentValues v){return null;}
 @Override public int delete(Uri u,String s,String[] a){return 0;}
 @Override public int update(Uri u,ContentValues v,String s,String[] a){return 0;}
}